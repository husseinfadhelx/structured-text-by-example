import assert from 'node:assert/strict'
import { readFileSync, readdirSync } from 'node:fs'
import { test } from 'node:test'
import { makeVM, parse, toSCL } from './interpreter.js'

const root = new URL('../', import.meta.url)
const dirs = readdirSync(root).filter((d) => /^\d\d-/.test(d))

test('there are 34 examples', () => assert.equal(dirs.length, 34))

for (const dir of dirs) {
  test(dir, () => {
    for (const file of ['program.st', 'program.ar.st']) {
      const code = readFileSync(new URL(`${dir}/${file}`, root), 'utf8')
      const prog = parse(code)
      const vm = makeVM(prog)
      for (let i = 0; i < 200; i++) vm.scan(50)
      assert.match(toSCL(prog), /END_FUNCTION_BLOCK/)
    }
    // the code shown and the code behind the link are the program itself
    const code = readFileSync(new URL(`${dir}/program.st`, root), 'utf8').trim()
    const page = readFileSync(new URL(`${dir}/README.md`, root), 'utf8')
    assert.ok(page.includes(code))
    assert.equal(decodeURIComponent(/\/en\/workshop\/st-lab#code=([^)]*)\)/.exec(page)[1]), code)
  })
}
