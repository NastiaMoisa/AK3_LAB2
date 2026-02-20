.syntax unified
.cpu cortex-m4
.thumb

.global lab1
.type lab1, %function

lab1:
  push {r4, r5, r6, lr} // зберегти регістри, що зберігаються викликаною функцією, та LR

  mov  r0, #7 // a (вхід)
  mov  r1, #4 // b (вхід)
  mov  r2, #5 // c (вхід)

  sub  r3, r0, r1 // r3 = a - b
  cmp  r3, #0 // перевірити (a - b) >= 0
  blt  negative_branch // перехід, якщо (a - b) < 0

  add  r4, r0, r1 // r4 = a + b
  cmp  r2, #0 // перевірити ділення на нуль
  beq  div_by_zero // перехід, якщо c == 0
  sdiv r0, r4, r2 // r0 = (a + b) / c
  b    done // завершити

negative_branch:
  cmp  r2, #0 // перевірити ділення на нуль
  beq  div_by_zero // перехід, якщо c == 0
  sdiv r0, r3, r2 // r0 = (a - b) / c
  b    done // завершити

div_by_zero:
  mov  r0, #0 // повернути 0, якщо c == 0

done:
  pop  {r4, r5, r6, pc} // повернення з функції
.size lab1, .-lab1
