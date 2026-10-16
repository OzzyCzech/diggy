index:
	@node -e '\
	import { glob } from "node:fs/promises";\
	const files = await glob("src/**/*.ts", { exclude: ["src/index.ts"] });\
	for await (const file of files) { console.log(`export * from "./` + file.slice(4, -3) + `.js"`)};\
	' > src/index.ts
	bun run format src/index.ts

.PHONY: $(MAKECMDGOALS)
