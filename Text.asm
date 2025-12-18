INCLUDE Irvine32.inc

.data
; Main menu
welcomeMsg BYTE "AB Restaurants - Food Delivery",0
mainMenu1 BYTE "1. Place New Order",0
mainMenu2 BYTE "2. View Current Order",0
mainMenu3 BYTE "3. Exit",0
chooseOption BYTE "Choice: ",0
invalidChoice BYTE "Invalid choice!",0

; Customer info
namePrompt BYTE "Name: ",0
addressPrompt BYTE "Address: ",0
helloMsg BYTE "Welcome ",0
deliveryMsg BYTE "Delivery to: ",0

; Categories
categoryHeader BYTE "Select Category:",0
category1 BYTE "1. Fast Food",0
category2 BYTE "2. Desi Food",0
category3 BYTE "3. Cold Drinks",0
category4 BYTE "4. Coffee",0
category0 BYTE "0. Checkout",0

; Fast Food items (replaced Food category)
fastFoodHeader BYTE "Fast Food Menu:",0
fastFood1 BYTE "1. Burger - $5.99",0
fastFood2 BYTE "2. Pizza - $8.49",0
fastFood3 BYTE "3. Fries - $3.99",0
fastFood4 BYTE "4. Sandwich - $4.99",0
fastFood0 BYTE "0. Back to Categories",0

; Desi Food items (new category)
desiFoodHeader BYTE "Desi Food Menu:",0
desiFood1 BYTE "1. Chicken Biryani - $12.99",0
desiFood2 BYTE "2. Mutton Karahi - $15.99",0
desiFood3 BYTE "3. Chicken Tikka - $10.99",0
desiFood4 BYTE "4. Daal Chawal - $8.99",0
desiFood5 BYTE "5. Chicken Korma - $13.99",0
desiFood0 BYTE "0. Back to Categories",0

; Cold Drinks items (replaced Drinks category with cold drinks names)
coldDrinksHeader BYTE "Cold Drinks Menu:",0
coldDrink1 BYTE "1. Pepsi - $1.99",0
coldDrink2 BYTE "2. Coca Cola - $2.49",0
coldDrink3 BYTE "3. 7Up - $1.99",0
coldDrink4 BYTE "4. Mountain Dew - $2.29",0
coldDrink5 BYTE "5. Mirinda - $2.19",0
coldDrink0 BYTE "0. Back to Categories",0

; Coffee items
coffeeHeader BYTE "Coffee Menu:",0
coffee1 BYTE "1. Espresso - $3.00",0
coffee2 BYTE "2. Latte - $4.00",0
coffee3 BYTE "3. Cappuccino - $4.50",0
coffee4 BYTE "4. Mocha - $5.00",0
coffee5 BYTE "5. Americano - $3.50",0
coffee0 BYTE "0. Back to Categories",0

; Order system
orderHeader BYTE "Your Order Summary:",0
customerInfo BYTE "Customer: ",0
deliveryInfo BYTE "Address: ",0
itemsMsg BYTE "Items: ",0
subtotalMsg BYTE "Subtotal: $",0
totalMsg BYTE "Total: $",0
thankMsg BYTE "Thank you for your order!",0
itemAdded BYTE "Item added to cart!",0
emptyCart BYTE "Your cart is empty.",0
pressKey BYTE "Press any key to continue...",0

; Buffers
customerName BYTE 30 DUP(0)
customerAddress BYTE 50 DUP(0)

; Prices in cents for efficient calculation
; Fast Food prices (Burger, Pizza, Fries, Sandwich)
fastFoodPrices DWORD 599, 849, 399, 499

; Desi Food prices (Chicken Biryani, Mutton Karahi, Chicken Tikka, Daal Chawal, Chicken Korma)
desiFoodPrices DWORD 1299, 1599, 1099, 899, 1399

; Cold Drinks prices (Pepsi, Coca Cola, 7Up, Mountain Dew, Mirinda)
coldDrinkPrices DWORD 199, 249, 199, 229, 219

; Coffee prices (Espresso, Latte, Cappuccino, Mocha, Americano)
coffeePrices DWORD 300, 400, 450, 500, 350

; Order tracking
itemCount DWORD 0
orderSubtotal DWORD 0

; Temporary storage for DisplayMenu parameters
tempHeader DWORD ?
tempItem1 DWORD ?
tempItem2 DWORD ?
tempItem3 DWORD ?
tempItem4 DWORD ?
tempItem5 DWORD ?
tempBackMsg DWORD ?
tempPrices DWORD ?
tempPrice DWORD ?
menuType BYTE ?  ; 0=fast food, 1=desi food, 2=cold drinks, 3=coffee

.code
main PROC
    call RunSystem
    exit
main ENDP

RunSystem PROC
Menu:
    call Clrscr
    
    ; Display header
    mov edx, OFFSET welcomeMsg
    call WriteString
    call Crlf
    mov al, '='
    mov ecx, 35
    call PrintChars
    call Crlf
    call Crlf
    
    ; Display menu options
    mov edx, OFFSET mainMenu1
    call WriteString
    call Crlf
    mov edx, OFFSET mainMenu2
    call WriteString
    call Crlf
    mov edx, OFFSET mainMenu3
    call WriteString
    call Crlf
    call Crlf
    
    ; Get user choice
    mov edx, OFFSET chooseOption
    call WriteString
    call ReadChar
    call WriteChar
    call Crlf
    call Crlf
    
    ; Process choice
    cmp al, '1'
    je PlaceOrder
    cmp al, '2'
    je ViewOrder
    cmp al, '3'
    je ExitProgram
    
    ; Invalid choice
    mov edx, OFFSET invalidChoice
    call WriteString
    call Crlf
    call WaitForKey
    jmp Menu

PlaceOrder:
    call GetCustomerInfo
    call ShoppingCart
    jmp Menu

ViewOrder:
    call DisplayOrderSummary
    jmp Menu

ExitProgram:
    ret
RunSystem ENDP

GetCustomerInfo PROC
    call Clrscr
    
    ; Display header
    mov edx, OFFSET welcomeMsg
    call WriteString
    call Crlf
    mov al, '-'
    mov ecx, 35
    call PrintChars
    call Crlf
    call Crlf
    
    ; Get customer name
    mov edx, OFFSET namePrompt
    call WriteString
    mov edx, OFFSET customerName
    mov ecx, SIZEOF customerName - 1
    call ReadString
    
    ; Get delivery address
    call Crlf
    mov edx, OFFSET addressPrompt
    call WriteString
    mov edx, OFFSET customerAddress
    mov ecx, SIZEOF customerAddress - 1
    call ReadString
    
    ; Display confirmation
    call Crlf
    mov al, '-'
    mov ecx, 35
    call PrintChars
    call Crlf
    
    mov edx, OFFSET helloMsg
    call WriteString
    mov edx, OFFSET customerName
    call WriteString
    call Crlf
    
    mov edx, OFFSET deliveryMsg
    call WriteString
    mov edx, OFFSET customerAddress
    call WriteString
    call Crlf
    
    call WaitForKey
    ret
GetCustomerInfo ENDP

ShoppingCart PROC
    ; Initialize order
    mov itemCount, 0
    mov orderSubtotal, 0
    
CategoryMenu:
    call Clrscr
    call ShowCustomerInfo
    
    ; Display category menu
    mov edx, OFFSET categoryHeader
    call WriteString
    call Crlf
    call Crlf
    
    mov edx, OFFSET category1
    call WriteString
    call Crlf
    mov edx, OFFSET category2
    call WriteString
    call Crlf
    mov edx, OFFSET category3
    call WriteString
    call Crlf
    mov edx, OFFSET category4
    call WriteString
    call Crlf
    mov edx, OFFSET category0
    call WriteString
    call Crlf
    call Crlf
    
    ; Show cart summary
    call ShowCartSummary
    call Crlf
    
    ; Get category choice
    mov edx, OFFSET chooseOption
    call WriteString
    call ReadChar
    call WriteChar
    call Crlf
    
    cmp al, '0'
    je Checkout
    cmp al, '1'
    je ShowFastFoodMenu
    cmp al, '2'
    je ShowDesiFoodMenu
    cmp al, '3'
    je ShowColdDrinksMenu
    cmp al, '4'
    je ShowCoffeeMenu
    
    jmp CategoryMenu
    
Checkout:
    call DisplayOrderSummary
    ret

ShowFastFoodMenu:
    mov tempHeader, OFFSET fastFoodHeader
    mov tempItem1, OFFSET fastFood1
    mov tempItem2, OFFSET fastFood2
    mov tempItem3, OFFSET fastFood3
    mov tempItem4, OFFSET fastFood4
    mov tempItem5, 0  ; No 5th item for fast food
    mov tempBackMsg, OFFSET fastFood0
    mov tempPrices, OFFSET fastFoodPrices
    mov menuType, 0  ; Fast food menu
    call DisplayMenu
    jmp CategoryMenu
    
ShowDesiFoodMenu:
    mov tempHeader, OFFSET desiFoodHeader
    mov tempItem1, OFFSET desiFood1
    mov tempItem2, OFFSET desiFood2
    mov tempItem3, OFFSET desiFood3
    mov tempItem4, OFFSET desiFood4
    mov tempItem5, OFFSET desiFood5
    mov tempBackMsg, OFFSET desiFood0
    mov tempPrices, OFFSET desiFoodPrices
    mov menuType, 1  ; Desi food menu
    call DisplayMenu
    jmp CategoryMenu
    
ShowColdDrinksMenu:
    mov tempHeader, OFFSET coldDrinksHeader
    mov tempItem1, OFFSET coldDrink1
    mov tempItem2, OFFSET coldDrink2
    mov tempItem3, OFFSET coldDrink3
    mov tempItem4, OFFSET coldDrink4
    mov tempItem5, OFFSET coldDrink5
    mov tempBackMsg, OFFSET coldDrink0
    mov tempPrices, OFFSET coldDrinkPrices
    mov menuType, 2  ; Cold drinks menu
    call DisplayMenu
    jmp CategoryMenu
    
ShowCoffeeMenu:
    mov tempHeader, OFFSET coffeeHeader
    mov tempItem1, OFFSET coffee1
    mov tempItem2, OFFSET coffee2
    mov tempItem3, OFFSET coffee3
    mov tempItem4, OFFSET coffee4
    mov tempItem5, OFFSET coffee5
    mov tempBackMsg, OFFSET coffee0
    mov tempPrices, OFFSET coffeePrices
    mov menuType, 3  ; Coffee menu
    call DisplayMenu
    jmp CategoryMenu
ShoppingCart ENDP

DisplayMenu PROC
MenuLoop:
    call Clrscr
    call ShowCustomerInfo
    
    ; Display menu header
    mov edx, tempHeader
    call WriteString
    call Crlf
    call Crlf
    
    ; Display items (1-4 always shown)
    mov edx, tempItem1
    call WriteString
    call Crlf
    mov edx, tempItem2
    call WriteString
    call Crlf
    mov edx, tempItem3
    call WriteString
    call Crlf
    mov edx, tempItem4
    call WriteString
    call Crlf
    
    ; Display 5th item if available
    cmp menuType, 0  ; Fast food doesn't have 5th item
    je SkipItem5
    mov edx, tempItem5
    call WriteString
    call Crlf
SkipItem5:
    
    call Crlf
    mov edx, tempBackMsg
    call WriteString
    call Crlf
    call Crlf
    
    ; Show cart summary
    call ShowCartSummary
    call Crlf
    
    ; Get item choice
    mov edx, OFFSET chooseOption
    call WriteString
    call ReadChar
    call WriteChar
    call Crlf
    
    ; Check for exit
    cmp al, '0'
    je ExitMenu
    
    ; Add selected item based on menu type
    cmp menuType, 0
    je ProcessFastFood
    cmp menuType, 1
    je ProcessDesiFood
    cmp menuType, 2
    je ProcessColdDrinks
    cmp menuType, 3
    je ProcessCoffee
    
ProcessFastFood:
    cmp al, '1'
    je AddFastFood1
    cmp al, '2'
    je AddFastFood2
    cmp al, '3'
    je AddFastFood3
    cmp al, '4'
    je AddFastFood4
    jmp MenuLoop
    
ProcessDesiFood:
    cmp al, '1'
    je AddDesiFood1
    cmp al, '2'
    je AddDesiFood2
    cmp al, '3'
    je AddDesiFood3
    cmp al, '4'
    je AddDesiFood4
    cmp al, '5'
    je AddDesiFood5
    jmp MenuLoop
    
ProcessColdDrinks:
    cmp al, '1'
    je AddColdDrink1
    cmp al, '2'
    je AddColdDrink2
    cmp al, '3'
    je AddColdDrink3
    cmp al, '4'
    je AddColdDrink4
    cmp al, '5'
    je AddColdDrink5
    jmp MenuLoop
    
ProcessCoffee:
    cmp al, '1'
    je AddCoffee1
    cmp al, '2'
    je AddCoffee2
    cmp al, '3'
    je AddCoffee3
    cmp al, '4'
    je AddCoffee4
    cmp al, '5'
    je AddCoffee5
    jmp MenuLoop

AddFastFood1:
    mov esi, tempPrices
    mov eax, [esi]
    jmp AddToCart
    
AddFastFood2:
    mov esi, tempPrices
    mov eax, [esi + 4]
    jmp AddToCart
    
AddFastFood3:
    mov esi, tempPrices
    mov eax, [esi + 8]
    jmp AddToCart
    
AddFastFood4:
    mov esi, tempPrices
    mov eax, [esi + 12]
    jmp AddToCart
    
AddDesiFood1:
    mov esi, tempPrices
    mov eax, [esi]
    jmp AddToCart
    
AddDesiFood2:
    mov esi, tempPrices
    mov eax, [esi + 4]
    jmp AddToCart
    
AddDesiFood3:
    mov esi, tempPrices
    mov eax, [esi + 8]
    jmp AddToCart
    
AddDesiFood4:
    mov esi, tempPrices
    mov eax, [esi + 12]
    jmp AddToCart
    
AddDesiFood5:
    mov esi, tempPrices
    mov eax, [esi + 16]
    jmp AddToCart
    
AddColdDrink1:
    mov esi, tempPrices
    mov eax, [esi]
    jmp AddToCart
    
AddColdDrink2:
    mov esi, tempPrices
    mov eax, [esi + 4]
    jmp AddToCart
    
AddColdDrink3:
    mov esi, tempPrices
    mov eax, [esi + 8]
    jmp AddToCart
    
AddColdDrink4:
    mov esi, tempPrices
    mov eax, [esi + 12]
    jmp AddToCart
    
AddColdDrink5:
    mov esi, tempPrices
    mov eax, [esi + 16]
    jmp AddToCart
    
AddCoffee1:
    mov esi, tempPrices
    mov eax, [esi]
    jmp AddToCart
    
AddCoffee2:
    mov esi, tempPrices
    mov eax, [esi + 4]
    jmp AddToCart
    
AddCoffee3:
    mov esi, tempPrices
    mov eax, [esi + 8]
    jmp AddToCart
    
AddCoffee4:
    mov esi, tempPrices
    mov eax, [esi + 12]
    jmp AddToCart
    
AddCoffee5:
    mov esi, tempPrices
    mov eax, [esi + 16]
    
AddToCart:
    add orderSubtotal, eax
    inc itemCount
    
    mov edx, OFFSET itemAdded
    call WriteString
    call Crlf
    call WaitForKey
    
ExitMenu:
    ret
DisplayMenu ENDP

ShowCartSummary PROC
    ; Display item count
    mov edx, OFFSET itemsMsg
    call WriteString
    mov eax, itemCount
    call WriteDec
    
    ; Display subtotal
    mov edx, OFFSET subtotalMsg
    call WriteString
    mov eax, orderSubtotal
    call DisplayPrice
    ret
ShowCartSummary ENDP

ShowCustomerInfo PROC
    ; Display customer info at top
    mov edx, OFFSET customerInfo
    call WriteString
    mov edx, OFFSET customerName
    call WriteString
    call Crlf
    
    mov edx, OFFSET deliveryInfo
    call WriteString
    mov edx, OFFSET customerAddress
    call WriteString
    call Crlf
    
    mov al, '-'
    mov ecx, 50
    call PrintChars
    call Crlf
    call Crlf
    ret
ShowCustomerInfo ENDP

DisplayOrderSummary PROC
    call Clrscr
    
    ; Display header
    mov edx, OFFSET orderHeader
    call WriteString
    call Crlf
    mov al, '='
    mov ecx, 40
    call PrintChars
    call Crlf
    call Crlf
    
    ; Check if cart is empty
    mov eax, itemCount
    cmp eax, 0
    jne ShowOrder
    
    ; Empty cart message
    mov edx, OFFSET emptyCart
    call WriteString
    call Crlf
    call Crlf
    jmp WaitAndExit
    
ShowOrder:
    ; Display customer info
    mov edx, OFFSET customerInfo
    call WriteString
    mov edx, OFFSET customerName
    call WriteString
    call Crlf
    
    mov edx, OFFSET deliveryInfo
    call WriteString
    mov edx, OFFSET customerAddress
    call WriteString
    call Crlf
    call Crlf
    
    ; Display item count
    mov edx, OFFSET itemsMsg
    call WriteString
    mov eax, itemCount
    call WriteDec
    call Crlf
    
    ; Display total
    mov edx, OFFSET totalMsg
    call WriteString
    mov eax, orderSubtotal
    call DisplayPrice
    call Crlf
    call Crlf
    
    ; Thank you message
    mov edx, OFFSET thankMsg
    call WriteString
    call Crlf
    
WaitAndExit:
    call Crlf
    mov edx, OFFSET pressKey
    call WriteString
    call ReadChar
    ret
DisplayOrderSummary ENDP

; Helper procedure to display price in dollars.cents format
; Input: EAX = price in cents
DisplayPrice PROC
    mov tempPrice, eax  ; Save price
    mov eax, tempPrice
    mov ebx, 100
    xor edx, edx
    div ebx
    
    ; Display dollars
    call WriteDec
    
    ; Display decimal point
    mov al, '.'
    call WriteChar
    
    ; Display cents with leading zero if needed
    mov eax, edx
    cmp eax, 10
    jae ShowCents
    push eax
    mov al, '0'
    call WriteChar
    pop eax
    
ShowCents:
    call WriteDec
    ret
DisplayPrice ENDP

; Helper procedure to print repeated characters
; ECX contains count, AL contains character
PrintChars PROC
L1:
    call WriteChar
    loop L1
    ret
PrintChars ENDP

; Helper procedure to wait for key press
WaitForKey PROC
    call Crlf
    mov edx, OFFSET pressKey
    call WriteString
    call ReadChar
    ret
WaitForKey ENDP

END main