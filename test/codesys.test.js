import assert from 'node:assert/strict'
import { readFileSync, readdirSync } from 'node:fs'
import { test } from 'node:test'
import { makeVM, parse, toSCL } from './interpreter.js'

const root = new URL('../codesys/', import.meta.url)
const read = (path) => readFileSync(new URL(path, root), 'utf8')
const run = (path) => {
  const vm = makeVM(parse(read(path)))
  const scan = (seconds, inputs = {}) => {
    for (let i = 0; i < Math.round(seconds * 20); i++) {
      for (const [k, v] of Object.entries(inputs)) vm.mem[k.toUpperCase()] = v
      vm.scan(50)
    }
  }
  return { on: (name) => !!vm.mem[name.toUpperCase()], scan }
}
const dirs = readdirSync(root).filter((d) => /^\d\d-/.test(d))

for (const dir of dirs) {
  test(`${dir}: page, link and export`, () => {
    const code = read(`${dir}/program.st`).trim()
    const page = read(`${dir}/README.md`)
    assert.ok(page.includes(code))
    for (const [, link] of page.matchAll(/st-lab#code=([^)]*)\)/g)) assert.equal(decodeURIComponent(link), code)
    assert.match(toSCL(parse(code)), /END_FUNCTION_BLOCK/)
  })
}

test('traffic light: side 2 loses its green after the first cycle, then keeps it', () => {
  const greens = (file) => {
    const p = run(`01-two-way-traffic-light/${file}`)
    p.scan(35)
    let one = 0
    let two = 0
    for (let i = 0; i < 1300; i++) {
      p.scan(0.05)
      assert.ok(!(p.on('G1') && p.on('G2')))
      one += p.on('G1')
      two += p.on('G2')
    }
    return [one > 0, two > 0]
  }
  assert.deepEqual(greens('original.st'), [true, false])
  assert.deepEqual(greens('program.st'), [true, true])
})

test('up and down: the first version is stuck at the top limit', () => {
  const a = run('02-up-down-with-limits/original.st')
  a.scan(1, { DOWN: true, L1: true })
  assert.equal(a.on('MDOWN'), false)
  const b = run('02-up-down-with-limits/program.st')
  b.scan(1, { BtnOpen: true })
  assert.equal(b.on('MotUp'), true)
  b.scan(1, { BtnOpen: false, LsOpen: true })
  assert.equal(b.on('MotUp'), false)
  b.scan(1, { BtnClose: true })
  assert.equal(b.on('MotDown'), true)
  b.scan(1, { BtnOpen: true })
  assert.ok(!b.on('MotUp') && !b.on('MotDown'))
})

test('sequential start: a short press finishes only in the fixed version', () => {
  const a = run('03-sequential-start/original.st')
  a.scan(0.5, { START: true })
  a.scan(12, { START: false })
  assert.deepEqual([a.on('CB1'), a.on('CB2')], [true, false])
  const b = run('03-sequential-start/program.st')
  b.scan(0.5, { PB1: true })
  b.scan(1, { PB1: false })
  assert.deepEqual([b.on('L1'), b.on('L2')], [true, false])
  b.scan(10)
  assert.ok(b.on('L2') && b.on('L3') && b.on('L4'))
  b.scan(0.1, { PB2: true })
  assert.ok(!b.on('L1') && !b.on('L4'))
})

test('stop, fill and go: outputs go off when their conditions go', () => {
  const a = run('04-stop-fill-and-go/original.st')
  a.scan(1, { START: true })
  a.scan(1, { START: false })
  assert.equal(a.on('MOT'), true)
  a.scan(1, { PROX: true })
  a.scan(1, { PROX: false })
  assert.equal(a.on('VALVE'), true)
  const b = run('04-stop-fill-and-go/program.st')
  b.scan(1, { Enable: true })
  assert.equal(b.on('Motor'), true)
  b.scan(1, { Prox: true })
  assert.deepEqual([b.on('Motor'), b.on('FillValve')], [false, true])
  b.scan(1, { Full: true })
  assert.deepEqual([b.on('Motor'), b.on('FillValve')], [true, false])
  b.scan(1, { Prox: false, Full: false })
  b.scan(1, { Prox: true })
  b.scan(1, { Prox: false })
  assert.equal(b.on('FillValve'), false)
  b.scan(1, { Enable: false })
  assert.equal(b.on('Motor'), false)
})

test('blink: the first version trips the watchdog', () => {
  assert.throws(() => run('05-blink-without-a-loop/original.st').scan(1))
  const b = run('05-blink-without-a-loop/program.st')
  let changes = 0
  let last = b.on('L1')
  for (let i = 0; i < 200; i++) {
    b.scan(0.05)
    changes += b.on('L1') !== last
    last = b.on('L1')
  }
  assert.ok(changes >= 15 && changes <= 20)
})
