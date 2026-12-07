# Ma nguon 6 -- cac thu tuc (dat sau Ma nguon 5)
.data
reading: .word 950, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
m1:  .asciiz "Thang "
m2:  .asciiz ": "
m3:  .asciiz " kWh - bac "
mt:  .asciiz "Tong: "
nl:  .asciiz "\n"
.text
.globl main
main:
  li   $s0, 111         # hai gia tri dung de kiem tra
  li   $s2, 222
  la   $a0, reading
  li   $a1, 12
  jal  year_report
  add  $t0, $v0, $zero  # tong dien nang
  li   $v0, 4
  la   $a0, mt
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall

# year_report: $a0 = dia chi reading, $a1 = so thang
#   in tung thang, tra ve $v0 = tong dien nang


# year_report:
# $a0 = dia chi reading
# $a1 = so thang
# Tra ve $v0 = tong dien nang

year_report:
    # Cap phat stack frame 24 byte
    addi $sp, $sp, -24

    # Luu cac thanh ghi can bao toan
    sw   $ra, 20($sp)
    sw   $s0, 16($sp)
    sw   $s1, 12($sp)
    sw   $s2, 8($sp)
    sw   $s3, 4($sp)
    sw   $s4, 0($sp)

    # Khoi tao cac gia tri
    add  $s0, $a0, $zero
    add  $s1, $a1, $zero
    li   $s2, 0
    li   $s3, 0

Loop:
    # Neu i == so thang thi thoat
    beq  $s2, $s1, Done

    # Tinh dia chi reading[i]
    sll  $t0, $s2, 2
    add  $t0, $s0, $t0

    # Lay hai chi so lien tiep
    lw   $a0, 0($t0)
    lw   $a1, 4($t0)

    # Goi usage
    jal  usage

    # Luu dien nang thang hien tai
    add  $s4, $v0, $zero

    # Cong vao tong dien nang
    add  $s3, $s3, $s4

    # Goi tier
    add  $a0, $s4, $zero
    jal  tier

    # Chuan bi tham so cho print_line
    addi $a0, $s2, 1
    add  $a1, $s4, $zero
    add  $a2, $v0, $zero

    # In thong tin thang
    jal  print_line

    # Tang chi so i
    addi $s2, $s2, 1
    j    Loop

Done:
    # Tra tong dien nang
    add  $v0, $s3, $zero

    # Khoi phuc cac thanh ghi
    lw   $s4, 0($sp)
    lw   $s3, 4($sp)
    lw   $s2, 8($sp)
    lw   $s1, 12($sp)
    lw   $s0, 16($sp)
    lw   $ra, 20($sp)

    # Giai phong stack frame
    addi $sp, $sp, 24

    jr   $ra
usage:
  sub  $v0, $a1, $a0
  jr   $ra
tier:
  # >>> chep thu tuc tier da viet o Buoc 1.2
  jr   $ra
# print_line (cho san): $a0 = thang, $a1 = dien nang, $a2 = bac
print_line:
  add  $t0, $a0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $a1, $zero
  syscall
  li   $v0, 4
  la   $a0, m3
  syscall
  li   $v0, 1
  add  $a0, $a2, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  jr   $ra
