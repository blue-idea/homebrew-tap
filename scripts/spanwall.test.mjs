import test from 'node:test'
import assert from 'node:assert/strict'
import { render } from './spanwall.mjs'
import { createHash } from 'node:crypto'

test('只接收稳定版本与完整摘要', () => {
  const tag = 'v0.1.0'
  const hash = createHash('sha256').update(tag).digest('hex')
  assert.match(render(tag, hash), /version "0\.1\.0"/)
  assert.ok(render(tag, hash).includes(hash))
  assert.throws(() => render(tag + '-beta', hash))
  assert.throws(() => render(tag, ''))
})
