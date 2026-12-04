# Instruções globais para agentes

## Commits

- Mensagem só com o título, em Conventional Commits e no idioma que o repositório já usa:
  `tipo(escopo): descrição` (ex.: `fix(compute): VMs die with the emulator`).
- Sem corpo e sem trailers (nada de `Co-Authored-By`).

## Comentários no código

- Comente só o que o código não diz: o porquê não óbvio, invariantes, armadilhas, o `SAFETY` de
  um bloco `unsafe`.
- Não descreva o que a linha faz, não narre a mudança, não repita o nome da função.
