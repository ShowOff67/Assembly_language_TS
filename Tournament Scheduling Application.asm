org 100h

.data
A db 100 dup(?)
message db 'Enter the Team Name: $'
totalteam db 'Total Team: $' 
totalmatch db 'Total Match: $'
newline db 10, 13, '$'  
combinations_msg db 'Tournament Matches: $'
combiantion db 'Match No:$'
vs db 'vs $'
m  db '*******************************************',10,13,'$'
m2 db '*  Welcome To Tournament Schedule Project *',10,13,'$'  
m3 db '*                                         *',10,13,'$'

.code
main proc
    mov ax, @data
    mov ds, ax   
    
    mov ah, 9
    lea dx, m
    int 21h  
    
    mov ah, 9
    lea dx, m2
    int 21h     
    
    mov ah, 9
    lea dx, m3
    int 21h   
    
    mov ah, 9
    lea dx, m
    int 21h

    mov dx, offset message  
    mov ah, 09h
    int 21h
   
    mov bx, 0    
    mov si, offset A

input_loop:
    mov ah, 01h  
    int 21h

    cmp al, 13
    je calculate_combinations

    mov [si], al  
    inc si      
    inc bx        

    mov dx, offset newline  
    mov ah, 09h
    int 21h

    jmp input_loop

calculate_combinations:
    mov dx, offset newline  
    mov ah, 09h
    int 21h
   
    mov dx, offset combinations_msg
    mov ah, 09h
    int 21h  
   
    mov dl, 10
    mov ah, 02
    int 21h
   
    mov dx, offset newline  
    mov ah, 09h
    int 21h
   
    mov cx, bx
    
    mov dx, offset totalteam
    mov ah, 09h
    int 21h 
    mov dx,bx
    add dx, 48
    mov ah,02h
    int 21h
    mov dx, offset newline  
    mov ah, 09h
    int 21h
    mov dx, offset newline  
    mov ah, 09h
    int 21h 
    
    mov dx, offset totalmatch
    mov ah, 09h
    int 21h 
    xor ax, ax 
    mov ax, bx
    sub bx, 1
    mul bx
    mov bx, 2
    div bx
    mov dx,ax
    add dx, 48          
    mov ah,02h
    int 21h 
    mov dx, offset newline  
    mov ah, 09h
    int 21h  
    mov dx, offset newline  
    mov ah, 09h
    int 21h       

    mov di, 0
    mov bl, 48
outer_loop:
    mov si, di

inner_loop:
    cmp si, cx
    je next_outer

    cmp di, si
    je skip_combination

    mov dx, offset combiantion
    mov ah, 09h
    int 21h  
    inc bl
    mov dl, bl
    mov ah, 02h
    int 21h
   
    mov dl, 32
    int 21h
   
    mov dl, [A + di]
    mov ah, 02h
    int 21h
    mov dl, 32
    int 21h
       
    mov dl, 'v'
    mov ah, 02h
    int 21h  
    mov dl, 's'
    mov ah, 02h
    int 21h
   
    mov dl, 32
    int 21h
     
    mov dl, [A + si]
    int 21h
    mov dl, 10
    int 21h  
    mov dl, 10
    int 21h
    mov dl, 13
    int 21h  

skip_combination:
    inc si
    jmp inner_loop

next_outer:
    inc di
    cmp di, cx
    jne outer_loop

    mov ah, 4ch
    int 21h
main endp
end main