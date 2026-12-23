; Copyright Elite Systems 1984, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g. Print_HighScore_Loop.

> $4000 @rom
> $4000 @start
> $4000 @expand=#DEF(#COLOUR(id)#LET(ink=$id&$07)#IF({ink}>=$00)(INK:#MAP({ink})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE)), #LET(paper=$id>>$03&$07)#IF({paper}>=$00)(PAPER:#MAP({paper})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE))#LET(bright=$id&$40)#IF({bright}>$00)( (BRIGHT))#LET(flash=$id&$80)#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#INK(id)#LET(bright=$id&$40)#LET(flash=$id&$80)#LET(ink=$id&$07)#IF({ink}>=$00)(#MAP({ink})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE))#IF({bright}>$00)( (BRIGHT))#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $4000 @expand=#DEF(#POKE()(anchor,text) #LINK(Pokes#$anchor)($text))
; System variables, for the ROM routines which the #SIM macros run.
> $4000 @defb=$5C00:$FF,$00,$00,$00,$FF,$00,$23,$0D,$0D,$23,$05,$00
> $4000 @defb=$5C0C:$00,$00,$00,$00,$01,$00,$06,$00,$0B,$00,$01,$00
> $4000 @defb=$5C18:$01,$00,$06,$00,$10,$00,$00,$00,$00,$00,$00,$00
> $4000 @defb=$5C24:$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
> $4000 @defb=$5C30:$00,$00,$00,$00,$00,$00,$00,$3C,$40,$00,$FF,$CD
> $4000 @defb=$5C3C:$00,$BC,$5D,$00,$00,$00,$0A,$00,$FF,$14,$00,$02
> $4000 @defb=$5C48:$07,$00,$00,$1C,$5D,$00,$00,$B6,$5C,$BB,$5C,$CB
> $4000 @defb=$5C54:$5C,$1F,$5E,$CA,$5C,$1D,$5D,$20,$5D,$1B,$5D,$55
> $4000 @defb=$5C60:$5D,$22,$5D,$22,$5D,$22,$5D,$2D,$92,$5C,$00,$00
> $4000 @defb=$5C6C:$00,$00,$00,$00,$00,$00,$00,$00,$B6,$1A,$00,$00
> $4000 @defb=$5C78:$08,$00,$00,$58,$FF,$00,$00,$21,$00,$5B,$21,$17
> $4000 @defb=$5C84:$00,$40,$20,$58,$21,$18,$21,$17,$01,$00,$00,$00
> $4000 @defb=$5C90:$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
> $4000 @defb=$5C9C:$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
> $4000 @defb=$5CA8:$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$BF,$5D
> $4000 @defb=$5CB4:$FF,$FF,$F4,$09,$A8,$10,$4B,$F4,$09,$C4,$15,$53
> $4000 @defb=$5CC0:$81,$0F,$C4,$15,$52,$F4,$09,$C4,$15,$50,$80
> $4000 @expand=#DEF(#ROOMTILE(set)#UDG($set+(#PEEK(#PC+$01)-$20)*$08,#PEEK(#PC)) Tile #N(#PEEK(#PC+$01)) in #COLOUR(#PEEK(#PC)), repeated #N(#PEEK(#PC+$02)) times.)
> $4000 @expand=#DEF(#ROOM(id)(name)#PUSHS #POKES$4000,$00,$1B00;$E809,$id;$6134,$01 #SIM(start=$602D,stop=$6133,iy=$5C3A,sp=$5DC0)#SCR$02,$00,$00,$20,$10($name)#POPS)
> $4000 @expand=#DEF(#MESSAGE(addr,width,height,first=$07,rest=$07)(name)#UDGS($width,$height,$02)($name)(#LET(c=#PEEK($addr+$y*($width+$01)+$x))#UDG(#IF({c}<$60)($FA32+{c}*$08,$FD32+({c}-$60)*$08),#IF($y)($rest,$first))(*message)message))
> $4000 @expand=#DEF(#GLOW(addr)(name)#UDGARRAY#(13,scale=2(#FOR($addr+$01,$addr+#PEEK$addr*$0D)||n|$9504,#PEEK(n)|;||))($name))
> $4000 @set-handle-unsupported-macros=1
b $4000 Loading Screen
@ $4000 org=$4000
@ $4000 label=Loading
D $4000 The loading screen, loaded by #R$E69B.
N $4000 #UDGTABLE { #SCR$02(loading) } UDGTABLE#
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

b $5B00 Control Panel Layout
@ $5B00 label=Control_Panel_Layout
D $5B00 #R$C0AA prints these tiles along the bottom six rows of the screen,
. then colours them using the attribute runs at #R$5BC8.
N $5B00 #UDGTABLE { #PUSHS #POKES$4000,$00,$1B00 #SIM(start=$C0AA,stop=$C1E0,iy=$5C3A,sp=$5DC0)#SCR$02,$00,$10,$20,$06(control-panel)#POPS } UDGTABLE#
N $5B00 Each byte is a tile number. #R$C0AA adds #N$07 to it and prints it
. using the tiles at #R$AAF8.
  $5B00,$C0,$20

u $5BC0
  $5BC0,$08

g $5BC8 Control Panel Attributes
@ $5BC8 label=Control_Panel_Attributes
D $5BC8 #R$C0AA colours the control panel using these attribute runs, as pairs
. of attribute and count, terminated by #N$FF.
B $5BC8,$02 #COLOUR(#PEEK(#PC)) for #N(#PEEK(#PC+$01)) cells.
B $5BCA,$02 #COLOUR(#PEEK(#PC)) for #N(#PEEK(#PC+$01)) cells.
B $5BCC,$02 #COLOUR(#PEEK(#PC)) for #N(#PEEK(#PC+$01)) cells.
B $5BCE,$02 #COLOUR(#PEEK(#PC)) for #N(#PEEK(#PC+$01)) cells.
B $5BD0,$02 Terminator.

u $5BD2 Unused
  $5BD2,$2E,$10

i $5C00

b $5CCB BASIC Program
@ $5CCB org=$5CCB
@ $5CCB label=Basic_Program
D $5CCB The BASIC program from the start of the tape, which loads #R$E69B and
. runs it.
B $5CCB,$2F Line 10: BORDER 0: CLEAR #N$5DBF: POKE #N($5C6B),#N$00.
B $5CFA,$22 Line 20: LOAD ""CODE #N$E69B: RANDOMIZE USR #N$E69B.

i $5D1C

c $5DC0 Draw Room
@ $5DC0 org=$5DC0
@ $5DC0 label=Draw_Room
D $5DC0 Draws the current room straight on to the screen.
  $5DC0,$05 Write #N$01 to *#R$6134.
  $5DC5,$03 Call #R$602D.
  $5DC8,$01 Return.

c $5DC9 Scroll Room
@ $5DC9 label=Scroll_Room
D $5DC9 Decodes the new room into the buffer at #R$EA60, then scrolls it on to
. the screen one character at a time, in the direction held at #R$E808.
  $5DC9,$05 Write #N$00 to *#R$6134.
  $5DCE,$03 Call #R$602D.
  $5DD1,$02 Jump to #R$5DE8.
N $5DD3 Scroll the screen by one character in the direction held at
. #R$E808.
@ $5DD3 label=Scroll_Screen
  $5DD3,$03 Fetch the scroll direction from *#R$E808.
  $5DD6,$05 Jump to #R$5ECA if the screen is scrolling left (moving right).
  $5DDB,$05 Jump to #R$5EF8 if the screen is scrolling right (moving left).
  $5DE0,$05 Jump to #R$5F26 if the screen is scrolling up (moving down).
  $5DE5,$03 Else jump to #R$5FAB to scroll the screen down (moving up).
N $5DE8 Set up the scroll for the direction of travel.
@ $5DE8 label=Scroll_Room_Setup
  $5DE8,$06 Point *#SKOOLKID$5C36(CHARS) at the tile set of the new room, which
. #R$602D stashed in *#SKOOLKID$5CB0(NMIADD).
N $5DEE Each direction has its own starting points in the buffer and on the
. screen.
  $5DEE,$03 Fetch the scroll direction from *#R$E808.
  $5DF1,$04 Jump to #R$5E4C if the helicopter is moving right.
  $5DF5,$04 Jump to #R$5E33 if the helicopter is moving left.
  $5DF9,$04 Jump to #R$5DFF if the helicopter is moving down.
  $5DFD,$02 Else jump to #R$5E19 as the helicopter is moving up.
N $5DFF Moving down: new rows come in at the bottom, starting from the top row
. of the buffer.
@ $5DFF label=Scroll_Room_Down
  $5DFF,$06 Point *#R$613A at the start of the buffer (#R$EA60).
  $5E05,$06 Write #N($0000,$04,$04) to *#R$6138, as each row follows on from the
. last.
  $5E0B,$05 Write #N$0F to *#R$613C, the bottom row of the room.
  $5E10,$06 Point *#R$619B at #N$59E0 (attribute buffer).
  $5E16,$03 Jump to #R$613D.
N $5E19 Moving up: new rows come in at the top, starting from the bottom row
. of the buffer.
@ $5E19 label=Scroll_Room_Up
  $5E19,$06 Point *#R$613A at the bottom row of the buffer.
  $5E1F,$06 Write #N($0040,$04,$04) to *#R$6138, to step back up a row after
. each row is drawn.
  $5E25,$05 Write #N$00 to *#R$613C, the top row of the room.
  $5E2A,$06 Point *#R$619B at #N$5800 (attribute buffer).
  $5E30,$03 Jump to #R$613D.
N $5E33 Moving left: new columns come in on the left, starting from the right
. column of the buffer.
@ $5E33 label=Scroll_Room_Left
  $5E33,$06 Point *#R$613A at the right column of the buffer.
  $5E39,$06 Write #N$0201 to *#R$6138, to step back up to the top of the column
. to the left.
  $5E3F,$05 Write #N$00 to *#R$613C, the left column of the screen.
  $5E44,$06 Point *#R$619B at #N$5800 (attribute buffer).
  $5E4A,$02 Jump to #R$5E63.
N $5E4C Moving right: new columns come in on the right, starting from the
. left column of the buffer.
@ $5E4C label=Scroll_Room_Right
  $5E4C,$06 Point *#R$613A at the start of the buffer (#R$EA60).
  $5E52,$06 Write #N$01FF to *#R$6138, to step back up to the top of the column
. to the right.
  $5E58,$05 Write #N$1F to *#R$613C, the right column of the screen.
  $5E5D,$06 Point *#R$619B at #N$581F (attribute buffer).
N $5E63 Scroll in #N$20 columns of #N$10 tiles.
@ $5E63 label=Scroll_Columns
  $5E63,$02 Set a column counter in #REGb.
N $5E65 Each time round this loop, the whole screen moves along by one
. character, which leaves a column free for the next part of the new room.
@ $5E65 label=Scroll_Columns_Loop
  $5E65,$01 Stash the column counter on the stack.
  $5E66,$03 Call #R$5DD3 to scroll the screen by one character.
N $5E69 Draw the new column from top to bottom.
  $5E69,$02 Set a row counter in #REGb.
N $5E6B This loop draws one tile at a time, moving down the column.
@ $5E6B label=Scroll_Columns_Tile
  $5E6B,$01 Stash the row counter on the stack.
  $5E6C,$04 Fetch the next tile from the buffer, using the pointer at *#R$613A.
  $5E70,$04 Jump to #R$5E7C if bit 7 of the tile is not set.
N $5E74 Printable characters stop at #N($7F), so tiles from #N$80 upwards are
. drawn as lower characters, from a font further on in the tile set.
  $5E74,$02 Tiles #N$80 and above are #N$60 lower, in the font #N$0300 bytes
. higher.
  $5E76,$06 Move *#SKOOLKID$5C36(CHARS) on by #N$0300.
N $5E7C Both kinds of tile continue here, with the character to draw in #REGa.
@ $5E7C label=Scroll_Columns_Draw_Tile
  $5E7C,$01 Stash the tile on the stack.
  $5E7D,$04 Convert the row counter into the row number in #REGb.
  $5E81,$04 Fetch the column number from *#R$613C into #REGc.
  $5E85,$01 Restore the tile from the stack.
  $5E86,$03 Call #R$C030 to draw the tile.
N $5E89 The tile has been drawn. Undo any change made to the font, then colour
. the tile using its attribute from the second half of the buffer.
  $5E89,$06 Point *#SKOOLKID$5C36(CHARS) back at the tile set of the room.
  $5E8F,$0A Move *#R$613A on to the tile below in the buffer.
  $5E99,$05 Fetch the attribute that goes with the tile.
  $5E9E,$04 Write it to the attribute buffer at *#R$619B.
  $5EA2,$07 Move *#R$619B down a row.
  $5EA9,$01 Restore the row counter from the stack.
  $5EAA,$02 Decrease the row counter by one and loop back to #R$5E6B until all
. #N$10 rows are done.
N $5EAC The column is finished, so move both pointers to the start of the next
. one.
  $5EAC,$03 Calculate the number of rows drawn.
  $5EAF,$0C Take *#R$6138 away from *#R$613A, to move it back up to the top of
. the next column of the buffer.
  $5EBB,$0B Move *#R$619B back up to the top row.
  $5EC6,$01 Restore the column counter from the stack.
  $5EC7,$02 Decrease the column counter by one and loop back to #R$5E65 until
. all #N$20 columns are done.
  $5EC9,$01 Return.
N $5ECA Scroll the room one character to the left, working down from the top
. pixel line.
@ $5ECA label=Scroll_Screen_Left
  $5ECA,$06 Point *#R$619D at #N$5800 (attribute buffer).
  $5ED0,$06 Point #REGde at #N$4000 (screen buffer) and #REGhl at the byte to
. its right.
  $5ED6,$02 Set a pixel line counter in #REGb.
N $5ED8 Move one pixel line along. The byte at the right-hand edge is left
. alone, as the new column is drawn over it.
@ $5ED8 label=Scroll_Screen_Left_Loop
  $5ED8,$03 Stash the pixel line counter and both screen buffer pointers on the
. stack.
  $5EDB,$05 Shift #N$1F bytes of this pixel line one byte to the left.
N $5EE0 Move both pointers down a pixel line. At the end of each character row,
. each of these calls also scrolls half of the row of attributes.
  $5EE0,$01 Restore the start of the line from the stack.
  $5EE1,$05 Write #N$00 to *#R$619F.
  $5EE6,$03 Call #R$5F4A to move down to the next pixel line.
  $5EE9,$02 Copy it to #REGde.
  $5EEB,$01 Restore the second pointer from the stack.
  $5EEC,$05 Write #N$01 to *#R$619F.
  $5EF1,$03 Call #R$5F4A to move down to the next pixel line.
  $5EF4,$01 Restore the pixel line counter from the stack.
  $5EF5,$02 Decrease the pixel line counter by one and loop back to #R$5ED8
. until all #N$80 pixel lines are done.
  $5EF7,$01 Return.
N $5EF8 Scroll the room one character to the right, working up from the bottom
. pixel line.
@ $5EF8 label=Scroll_Screen_Right
  $5EF8,$06 Point *#R$619D at #N$59FF (attribute buffer).
  $5EFE,$06 Point #REGde at #N$4FFF (screen buffer) and #REGhl at the byte to
. its left.
  $5F04,$02 Set a pixel line counter in #REGb.
N $5F06 Move one pixel line along. The byte at the left-hand edge is left
. alone, as the new column is drawn over it.
@ $5F06 label=Scroll_Screen_Right_Loop
  $5F06,$03 Stash the pixel line counter and both screen buffer pointers on the
. stack.
  $5F09,$05 Shift #N$1F bytes of this pixel line one byte to the right.
N $5F0E Move both pointers up a pixel line. At the top of each character row,
. each of these calls also scrolls half of the row of attributes.
  $5F0E,$01 Restore the end of the line from the stack.
  $5F0F,$05 Write #N$00 to *#R$619F.
  $5F14,$03 Call #R$5FCF to move up to the previous pixel line.
  $5F17,$02 Copy it to #REGde.
  $5F19,$01 Restore the second pointer from the stack.
  $5F1A,$05 Write #N$01 to *#R$619F.
  $5F1F,$03 Call #R$5FCF to move up to the previous pixel line.
  $5F22,$01 Restore the pixel line counter from the stack.
  $5F23,$02 Decrease the pixel line counter by one and loop back to #R$5F06
. until all #N$80 pixel lines are done.
  $5F25,$01 Return.
N $5F26 Scroll the room up by one character. Each pixel line is copied from
. the same line of the character below, working down from the top.
@ $5F26 label=Scroll_Screen_Up
  $5F26,$06 Point *#R$619D at #N$5800 (attribute buffer).
  $5F2C,$06 Point #REGde at #N$4000 (screen buffer) and #REGhl at the line one
. character below it.
  $5F32,$02 Set a pixel line counter in #REGb.
N $5F34 This loop copies one pixel line at a time.
@ $5F34 label=Scroll_Screen_Up_Loop
  $5F34,$03 Stash the pixel line counter and both screen buffer pointers on the
. stack.
  $5F37,$05 Copy #N$20 bytes of the lower line up.
N $5F3C Move both pointers down a pixel line. At the end of each character row,
. each of these calls also scrolls some of the attributes.
  $5F3C,$01 Restore the destination line from the stack.
  $5F3D,$03 Call #R$5F4A to move down to the next pixel line.
  $5F40,$02 Copy it to #REGde.
  $5F42,$01 Restore the source line from the stack.
  $5F43,$03 Call #R$5F4A to move down to the next pixel line.
  $5F46,$01 Restore the pixel line counter from the stack.
  $5F47,$02 Decrease the pixel line counter by one and loop back to #R$5F34
. until all #N$80 pixel lines are done.
  $5F49,$01 Return.
N $5F4A Move #REGhl down one pixel line in the screen buffer, and scroll a
. row of attributes when it crosses into the next character row.
@ $5F4A label=Scroll_Next_Line
  $5F4A,$01 Fetch the high byte of the screen address.
  $5F4B,$02,b$01 Keep only bits 0-2 (the pixel line within the character).
  $5F4D,$04 Jump to #R$5F53 if this is the last pixel line of the character.
N $5F51 There are more lines in this character, so just move down one.
  $5F51,$01 Move down one pixel line.
  $5F52,$01 Return.
N $5F53 This is the end of a character row, so the attributes need scrolling
. too.
@ $5F53 label=Scroll_Next_Line_Row
  $5F53,$02 Stash the screen pointers on the stack.
  $5F55,$03 Call #R$5F73 to scroll the attributes.
  $5F58,$02 Restore the screen pointers from the stack.
N $5F5A Work out the address of the top pixel line in the next character row.
. The screen buffer is split into thirds of eight rows each.
  $5F5A,$01 Move back up to the top pixel line of the character.
  $5F5B,$02,b$01 Keep only bits 3-7.
  $5F5D,$01 Write it back to #REGh.
  $5F5E,$01 Fetch the low byte of the screen address.
  $5F5F,$02,b$01 Keep only bits 5-7 (the row within the third).
  $5F61,$04 Jump to #R$5F6A if this is the last row in the third of the screen.
N $5F65 The next row is in the same third of the screen.
  $5F65,$04 Move down one character row.
  $5F69,$01 Return.
N $5F6A The next row is in the next third of the screen.
@ $5F6A label=Scroll_Next_Line_Third
  $5F6A,$01 Move to the top row of the next third of the screen.
  $5F6B,$02,b$01 Keep only bits 0-4.
  $5F6D,$01 Write it back to #REGl.
  $5F6E,$04 Move on #N$08 to the high byte, for the next third.
  $5F72,$01 Return.
N $5F73 Shift some of the attributes left, or up, depending on the direction of
. travel.
@ $5F73 label=Scroll_Attributes_Forward
  $5F73,$07 Point #REGde and #REGhl at the current attribute address held at
. *#R$619D.
  $5F7A,$07 Jump to #R$5F8C if *#R$E808 shows that the screen is scrolling left.
N $5F81 Scrolling up. Every call copies #N$0F attributes from the row below, so
. the #N$20 calls copy #N$01E0 in all. That is every row except the last, which
. is about to be drawn over.
  $5F81,$04 Point #REGhl at the row below.
  $5F85,$05 Write #N$01 to *#R$619F.
  $5F8A,$02 Jump to #R$5F8D.
N $5F8C Scrolling left. The two calls for each row copy #N$10 attributes and
. then #N($0F), which leaves the right-most one for the new column.
@ $5F8C label=Scroll_Attributes_Forward_Left
  $5F8C,$01 Point #REGhl at the attribute to the right.
N $5F8D Both directions meet here, with #REGhl pointing at the attributes to
. copy.
@ $5F8D label=Scroll_Attributes_Forward_Copy
  $5F8D,$03 Set the count to #N($0010,$04,$04).
  $5F90,$07 Jump to #R$5FA4 if *#R$619F is not #N$01.
N $5F97 This is a short copy, of #N$0F attributes.
  $5F97,$01 Copy one less attribute.
  $5F98,$02 Copy the attributes.
  $5F9A,$07 Jump to #R$5FA6 if *#R$E808 shows that the screen isn't scrolling
. left.
N $5FA1 When scrolling left, step over the attribute at the end of the row so
. the next call starts on a new row.
  $5FA1,$01 Skip the right-most attribute.
  $5FA2,$02 Jump to #R$5FA6.
N $5FA4 This is a full copy, of #N$10 attributes.
@ $5FA4 label=Scroll_Attributes_Forward_Copy_All
  $5FA4,$02 Copy the attributes.
N $5FA6 Keep the address, ready for the next call to carry on from.
@ $5FA6 label=Scroll_Attributes_Forward_Store
  $5FA6,$04 Write the new attribute address to *#R$619D.
  $5FAA,$01 Return.
N $5FAB Scroll the room down by one character. Each pixel line is copied from
. the same line of the character above, working up from the bottom.
@ $5FAB label=Scroll_Screen_Down
  $5FAB,$06 Point *#R$619D at #N$59FF (attribute buffer).
  $5FB1,$06 Point #REGde at #N$4FFF (screen buffer) and #REGhl at the line one
. character above it.
  $5FB7,$02 Set a pixel line counter in #REGb.
N $5FB9 This loop copies one pixel line at a time.
@ $5FB9 label=Scroll_Screen_Down_Loop
  $5FB9,$03 Stash the pixel line counter and both screen buffer pointers on the
. stack.
  $5FBC,$05 Copy #N$20 bytes of the upper line down.
N $5FC1 Move both pointers up a pixel line. At the top of each character row,
. each of these calls also scrolls some of the attributes.
  $5FC1,$01 Restore the destination line from the stack.
  $5FC2,$03 Call #R$5FCF to move up to the previous pixel line.
  $5FC5,$02 Copy it to #REGde.
  $5FC7,$01 Restore the source line from the stack.
  $5FC8,$03 Call #R$5FCF to move up to the previous pixel line.
  $5FCB,$01 Restore the pixel line counter from the stack.
  $5FCC,$02 Decrease the pixel line counter by one and loop back to #R$5FB9
. until all #N$80 pixel lines are done.
  $5FCE,$01 Return.
N $5FCF Move #REGhl up one pixel line in the screen buffer, and scroll a row
. of attributes when it crosses into the previous character row.
@ $5FCF label=Scroll_Previous_Line
  $5FCF,$01 Fetch the high byte of the screen address.
  $5FD0,$02,b$01 Keep only bits 0-2 (the pixel line within the character).
  $5FD2,$02 Jump to #R$5FD6 if this is the top pixel line of the character.
N $5FD4 There are more lines in this character, so just move up one.
  $5FD4,$01 Move up one pixel line.
  $5FD5,$01 Return.
N $5FD6 This is the start of a character row, so the attributes need scrolling
. too.
@ $5FD6 label=Scroll_Previous_Line_Row
  $5FD6,$02 Stash the screen pointers on the stack.
  $5FD8,$03 Call #R$5FF4 to scroll the attributes.
  $5FDB,$02 Restore the screen pointers from the stack.
N $5FDD Work out the address of the bottom pixel line in the previous character
. row.
  $5FDD,$01 Move down to the bottom pixel line of the character.
  $5FDE,$02,b$01 Set bits 0-2.
  $5FE0,$01 Write it back to #REGh.
  $5FE1,$01 Fetch the low byte of the screen address.
  $5FE2,$02,b$01 Keep only bits 5-7 (the row within the third).
  $5FE4,$02 Jump to #R$5FEB if this is the top row in the third of the screen.
N $5FE6 The previous row is in the same third of the screen.
  $5FE6,$04 Move up one character row.
  $5FEA,$01 Return.
N $5FEB The previous row is in the previous third of the screen.
@ $5FEB label=Scroll_Previous_Line_Third
  $5FEB,$01 Move to the bottom row of the previous third of the screen.
  $5FEC,$02,b$01 Set bits 5-7.
  $5FEE,$01 Write it back to #REGl.
  $5FEF,$04 Move back #N$08 in the high byte, for the previous third.
  $5FF3,$01 Return.
N $5FF4 Shift some of the attributes right, or down, depending on the direction
. of travel.
@ $5FF4 label=Scroll_Attributes_Back
  $5FF4,$07 Point #REGhl and #REGde at the current attribute address held at
. *#R$619D.
  $5FFB,$07 Jump to #R$600E if *#R$E808 shows that the screen is scrolling
. right.
N $6002 Scrolling down. Every call copies #N$10 attributes from the row above,
. so the #N$20 calls cover all #N$0200 of them. The top row is about to be drawn
. over.
  $6002,$05 Point #REGhl at the row above.
  $6007,$05 Write #N$00 to *#R$619F.
  $600C,$02 Jump to #R$600F.
N $600E Scrolling right. The two calls for each row copy #N$10 attributes and
. then #N($0F), which leaves the left-most one for the new column.
@ $600E label=Scroll_Attributes_Back_Right
  $600E,$01 Point #REGhl at the attribute to the left.
N $600F Both directions meet here, with #REGhl pointing at the attributes to
. copy.
@ $600F label=Scroll_Attributes_Back_Copy
  $600F,$03 Set the count to #N($0010,$04,$04).
  $6012,$07 Jump to #R$6026 if *#R$619F is not #N$01.
N $6019 This is a short copy, of #N$0F attributes.
  $6019,$01 Copy one less attribute.
  $601A,$02 Copy the attributes.
  $601C,$07 Jump to #R$6028 if *#R$E808 shows that the screen isn't scrolling
. right.
N $6023 When scrolling right, step over the attribute at the start of the row so
. the next call starts on a new row.
  $6023,$01 Skip the left-most attribute.
  $6024,$02 Jump to #R$6028.
N $6026 This is a full copy, of #N$10 attributes.
@ $6026 label=Scroll_Attributes_Back_Copy_All
  $6026,$02 Copy the attributes.
N $6028 Keep the address, ready for the next call to carry on from.
@ $6028 label=Scroll_Attributes_Back_Store
  $6028,$04 Write the new attribute address to *#R$619D.
  $602C,$01 Return.

c $602D Decode Room
@ $602D label=Decode_Room
D $602D Decodes the room numbered at *#R$E809 into the buffer at #R$EA60,
. and also prints it if *#R$6134 is #N$01.
N $602D Each room is a run-length list of three-byte entries: attribute,
. tile and count. The tiles are printed first, then the list is read again
. for the attributes.
  $602D,$06 Point *#R$6135 at the start of the buffer (#R$EA60).
N $6033 Set INK and PAPER to #INK($00), so the tiles can't be seen on the
. screen until they're coloured at the end.
  $6033,$08 Write #COLOUR$00 to *#SKOOLKID$5C8F(ATTR_T) and
. *#SKOOLKID$5C8D(ATTR_P).
N $603B Find the entry for this room in the table at #R$E86C. Each entry is
. four bytes long, and starts with the number of the tile set to use.
  $603B,$0B Calculate the offset of the room at *#R$E809 in the table at
. #R$E86C.
  $6046,$05 Point #REGhl at the entry in #R$E86C and stash it on the stack.
  $604B,$01 Fetch the tile set number.
  $604C,$04 Jump to #R$6056 if it's tile set #N$01.
  $6050,$04 Jump to #R$605B if it's tile set #N$02.
  $6054,$02 Else jump to #R$6060.
N $6056 Tile set #N$01 was chosen.
@ $6056 label=Decode_Room_Tiles_One
  $6056,$03 Point #REGhl at #R$9538.
  $6059,$02 Jump to #R$6063.
N $605B Tile set #N$02 was chosen.
@ $605B label=Decode_Room_Tiles_Two
  $605B,$03 Point #REGhl at #R$9B30.
  $605E,$02 Jump to #R$6063.
N $6060 Any other number uses the third tile set.
@ $6060 label=Decode_Room_Tiles_Three
  $6060,$03 Point #REGhl at #R$A128.
N $6063 All three choices meet here, with #REGhl pointing at the tile set. The
. first tile is character #N($20), so the font has to start #N$0100 bytes
. earlier.
@ $6063 label=Decode_Room_Set_Font
  $6063,$07 Point *#SKOOLKID$5C36(CHARS) #N$0100 bytes before the tile set, and
. keep a copy in *#SKOOLKID$5CB0(NMIADD).
N $606A The last two bytes of the table entry are the address of the room data.
. Two pointers to it are kept: *#R$E864 for printing the tiles, and
. *#R$E866 for reading the attributes afterwards.
  $606A,$01 Restore the table entry from the stack.
  $606B,$07 Fetch the address of the room data (high byte first).
  $6072,$08 Write it to both *#R$E864 and *#R$E866.
N $607A Get ready to print from the top left corner, with no cells done yet.
  $607A,$09 Print AT #N($00), #N$00.
  $6083,$06 Write #N($0000,$04,$04) to *#R$E868.
N $6089 The first pass handles the tiles. This is the start of the loop for
. each entry in the room data.
@ $6089 label=Decode_Room_Tiles
  $6089,$06 Fetch the tile from the current entry at *#R$E864.
  $608F,$03 Keep a copy of the tile in *#R$6137.
  $6092,$04 Jump to #R$60A0 if bit 7 of the tile is not set.
N $6096 Printable characters stop at #N($7F), so tiles from #N$80 upwards are
. printed as lower characters, from a font further on in the tile set.
  $6096,$06 Move *#SKOOLKID$5C36(CHARS) on by #N$0300.
  $609C,$04 Tiles #N$80 and above are #N$60 lower in that part of the font.
N $60A0 Both kinds of tile continue here, with the character to print in
. #REGd.
@ $60A0 label=Decode_Room_Count
  $60A0,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$7F | SPACE | FULL-STOP | M | N | B }
. TABLE#
  $60A5,$02 Test bit 0 (SPACE), though nothing uses the result.
  $60A7,$01 No operation.
  $60A8,$08 Fetch the count from the current entry at *#R$E864.
N $60B0 This loop repeats the tile for each cell in the run.
@ $60B0 label=Decode_Room_Tile_Loop
  $60B0,$02 Stash the count and the tile on the stack.
  $60B2,$07 Jump to #R$60BC if *#R$6134 is not #N$01.
  $60B9,$03 Print the tile.
N $60BC The tile always goes into the buffer, whether or not it was printed.
. This uses the original tile number, not the character it was printed as.
@ $60BC label=Decode_Room_Buffer_Tile
  $60BC,$07 Write the original tile from *#R$6137 to the buffer at *#R$6135.
  $60C3,$04 Move *#R$6135 on to the next cell.
  $60C7,$07 Increment the cell counter at *#R$E868.
  $60CE,$05 Jump to #R$60E8 once all #N$0200 cells have been done.
N $60D3 The room isn't finished, so carry on with the run.
  $60D3,$02 Restore the tile and the count from the stack.
  $60D5,$02 Decrease the count by one and loop back to #R$60B0 until it is zero.
N $60D7 The run is finished. Undo any change made to the font for tiles #N$80
. and above, then move on to the next entry.
  $60D7,$06 Point *#SKOOLKID$5C36(CHARS) back at the tile set.
  $60DD,$09 Move *#R$E864 on to the next entry.
  $60E6,$02 Jump to #R$6089.
N $60E8 All of the tiles are done. The second pass reads the room data again
. from the start, this time for the attributes.
@ $60E8 label=Decode_Room_Attributes
  $60E8,$02 Discard the tile and the count from the stack.
  $60EA,$06 Point *#SKOOLKID$5C36(CHARS) at the ROM font.
  $60F0,$06 Write #N($0000,$04,$04) to *#R$E868.
  $60F6,$07 Jump to #R$6103 if *#R$6134 is #N$01.
N $60FD The room is only being buffered, so the attributes go there too.
  $60FD,$04 The attributes follow the tiles in the buffer, so start one byte
. after *#R$6135.
  $6101,$02 Jump to #R$6106.
N $6103 The room is being printed, so colour the screen directly.
@ $6103 label=Decode_Room_Attributes_Screen
  $6103,$03 Point #REGhl at #N$5800 (attribute buffer).
N $6106 Both choices meet here, with #REGhl pointing at the first attribute.
@ $6106 label=Decode_Room_Attributes_Start
  $6106,$01 Stash the destination on the stack.
N $6107 This is the start of the loop for each entry in the room data.
@ $6107 label=Decode_Room_Attributes_Loop
  $6107,$05 Fetch the attribute from the current entry at *#R$E866 into
. #REGd.
  $610C,$05 Fetch the count from the same entry into #REGb.
  $6111,$01 Restore the destination from the stack.
N $6112 This loop repeats the attribute for each cell in the run.
@ $6112 label=Decode_Room_Attributes_Write
  $6112,$01 Write the attribute to the destination.
  $6113,$01 Stash the destination on the stack.
  $6114,$07 Increment the cell counter at *#R$E868.
  $611B,$06 Jump to #R$6132 once all #N$0200 cells have been done.
N $6121 The room isn't finished, so carry on with the run.
  $6121,$02 Restore the attribute and the destination.
  $6123,$01 Move on to the next cell.
  $6124,$02 Decrease the count by one and loop back to #R$6112 until it is zero.
N $6126 The run is finished, so move on to the next entry.
  $6126,$01 Stash the destination on the stack.
  $6127,$09 Move *#R$E866 on to the next entry.
  $6130,$02 Jump to #R$6107.
N $6132 All of the attributes are done, so tidy up the stack and finish.
@ $6132 label=Decode_Room_Done
  $6132,$01 Discard the destination from the stack.
  $6133,$01 Return.

g $6134 Room Draw Flag
@ $6134 label=Room_Draw_Flag
D $6134 #N$01 when #R$602D prints the room on to the screen, #N$00 when it
. only fills the buffer.
B $6134,$01

g $6135 Room Buffer Pointer
@ $6135 label=Room_Buffer_Pointer
D $6135 Where #R$602D writes the next tile in the buffer.
W $6135,$02

g $6137 Room Tile
@ $6137 label=Room_Tile
D $6137 The tile #R$602D is printing.
B $6137,$01

g $6138 Scroll Buffer Step
@ $6138 label=Scroll_Buffer_Step
D $6138 How far #R$5DC9 moves back in the buffer after each column or row.
W $6138,$02

g $613A Scroll Buffer Pointer
@ $613A label=Scroll_Buffer_Pointer
D $613A The next tile #R$5DC9 draws from the buffer.
W $613A,$02

g $613C Scroll Position
@ $613C label=Scroll_Position
D $613C The column, or row, #R$5DC9 draws new tiles into.
B $613C,$01

c $613D Scroll Rows
@ $613D label=Scroll_Rows
D $613D Scrolls in the #N$10 rows of a new room, one row of #N$20 tiles at a
. time, for #R$5DC9.
  $613D,$02 Set a row counter in #REGb.
N $613F Each time round this loop, the whole screen moves up or down by one
. character, which leaves a row free for the next part of the new room.
@ $613F label=Scroll_Rows_Loop
  $613F,$01 Stash the row counter on the stack.
  $6140,$03 Call #R$5DD3 to scroll the screen by one character.
N $6143 Draw the new row from left to right.
  $6143,$02 Set a column counter in #REGb.
N $6145 This loop draws one tile at a time, moving along the row.
@ $6145 label=Scroll_Rows_Tile
  $6145,$01 Stash the column counter on the stack.
  $6146,$04 Fetch the next tile from the buffer, using the pointer at *#R$613A.
  $614A,$04 Jump to #R$6156 if bit 7 of the tile is not set.
N $614E Printable characters stop at #N($7F), so tiles from #N$80 upwards are
. drawn as lower characters, from a font further on in the tile set.
  $614E,$02 Tiles #N$80 and above are #N$60 lower, in the font #N$0300 bytes
. higher.
  $6150,$06 Move *#SKOOLKID$5C36(CHARS) on by #N$0300.
N $6156 Both kinds of tile continue here, with the character to draw in #REGa.
@ $6156 label=Scroll_Rows_Draw_Tile
  $6156,$01 Stash the tile on the stack.
  $6157,$04 Convert the column counter into the column number in #REGc.
  $615B,$04 Fetch the row number from *#R$613C into #REGb.
  $615F,$01 Restore the tile from the stack.
  $6160,$03 Call #R$C030 to draw the tile.
N $6163 The tile has been drawn. Undo any change made to the font, then colour
. the tile using its attribute from the second half of the buffer.
  $6163,$06 Point *#SKOOLKID$5C36(CHARS) back at the tile set of the room.
  $6169,$07 Move *#R$613A on to the next tile in the buffer.
  $6170,$05 Fetch the attribute that goes with the tile.
  $6175,$04 Write it to the attribute buffer at *#R$619B.
  $6179,$04 Move *#R$619B on to the next column.
N $617D Carry on until the row is finished.
  $617D,$01 Restore the column counter from the stack.
  $617E,$02 Decrease the column counter by one and loop back to #R$6145 until
. all #N$20 columns are done.
N $6180 The row is finished. The buffer pointer has already reached the start of
. the row below, which is the next one when moving down. When moving up,
. *#R$6138 takes it back two rows, to the row above the one just drawn.
  $6180,$0C Take *#R$6138 away from *#R$613A, to move it to the start of the
. next row of the buffer.
N $618C The new row is always drawn in the same place, so go back to the start
. of it.
  $618C,$0B Move *#R$619B back to the start of the row.
N $6197 Carry on until the whole room is on the screen.
  $6197,$01 Restore the row counter from the stack.
  $6198,$02 Decrease the row counter by one and loop back to #R$613F until all
. #N$10 rows are done.
  $619A,$01 Return.

g $619B Scroll Attribute Pointer
@ $619B label=Scroll_Attribute_Pointer
D $619B Where #R$5DC9 writes the attribute of the next tile it draws.
W $619B,$02

g $619D Scroll Attribute Row
@ $619D label=Scroll_Attribute_Row
D $619D The row of attributes being moved along by #R$5F73 and #R$5FF4.
W $619D,$02

g $619F Scroll Attribute Half
@ $619F label=Scroll_Attribute_Half
D $619F Tells #R$5F73 and #R$5FF4 which half of the row of attributes they're
. moving.
B $619F,$01

u $61A0
  $61A0,$08

b $61A8 Room Data: Room #N$01
@ $61A8 label=Room_Data_One
D $61A8 Room #N($01), drawn using the tiles at #R$9538.
N $61A8 #UDGTABLE { #ROOM$01(room-01) } UDGTABLE#
N $61A8 Each entry is the attribute, the tile and the count.
  $61A8,$03 #ROOMTILE$9538
L $61A8,$03,$0103,$02

b $64B1 Room Data: Room #N$02
@ $64B1 label=Room_Data_Two
D $64B1 Room #N($02), drawn using the tiles at #R$9538.
N $64B1 #UDGTABLE { #ROOM$02(room-02) } UDGTABLE#
N $64B1 Each entry is the attribute, the tile and the count.
  $64B1,$03 #ROOMTILE$9538
L $64B1,$03,$0134,$02

b $684D Room Data: Room #N$03
@ $684D label=Room_Data_Three
D $684D Room #N($03), drawn using the tiles at #R$9538.
N $684D #UDGTABLE { #ROOM$03(room-03) } UDGTABLE#
N $684D Each entry is the attribute, the tile and the count.
  $684D,$03 #ROOMTILE$9538
L $684D,$03,$010B,$02

b $6B6E Room Data: Room #N$04
@ $6B6E label=Room_Data_Four
D $6B6E Room #N($04), drawn using the tiles at #R$9538.
N $6B6E #UDGTABLE { #ROOM$04(room-04) } UDGTABLE#
N $6B6E Each entry is the attribute, the tile and the count.
  $6B6E,$03 #ROOMTILE$9538
L $6B6E,$03,$0175,$02

b $6FCD Room Data: Room #N$05
@ $6FCD label=Room_Data_Five
D $6FCD Room #N$05 is solid rock: three runs of a blank tile which fill all
. #N$0200 cells.
N $6FCD Each entry is the attribute, the tile and the count.
  $6FCD,$03 #ROOMTILE$9B30
L $6FCD,$03,$03,$02

b $6FD6 Room Data: Room #N$06
@ $6FD6 label=Room_Data_Six
D $6FD6 Room #N($06), drawn using the tiles at #R$9B30.
N $6FD6 #UDGTABLE { #ROOM$06(room-06) } UDGTABLE#
N $6FD6 Each entry is the attribute, the tile and the count.
  $6FD6,$03 #ROOMTILE$9B30
L $6FD6,$03,$0175,$02

b $7435 Room Data: Room #N$07
@ $7435 label=Room_Data_Seven
D $7435 Room #N($07), drawn using the tiles at #R$9B30.
N $7435 #UDGTABLE { #ROOM$07(room-07) } UDGTABLE#
N $7435 Each entry is the attribute, the tile and the count.
  $7435,$03 #ROOMTILE$9B30
L $7435,$03,$FA,$02

b $7723 Room Data: Room #N$08
@ $7723 label=Room_Data_Eight
D $7723 Room #N($08), drawn using the tiles at #R$9B30.
N $7723 #UDGTABLE { #ROOM$08(room-08) } UDGTABLE#
N $7723 Each entry is the attribute, the tile and the count.
  $7723,$03 #ROOMTILE$9B30
L $7723,$03,$0143,$02

b $7AEC Room Data: Room #N$09
@ $7AEC label=Room_Data_Nine
D $7AEC Room #N$09 is solid rock: three runs of a blank tile which fill all
. #N$0200 cells.
N $7AEC Each entry is the attribute, the tile and the count.
  $7AEC,$03 #ROOMTILE$A128
L $7AEC,$03,$03,$02

b $7AF5 Room Data: Room #N$0A
@ $7AF5 label=Room_Data_Ten
D $7AF5 Room #N($0A), drawn using the tiles at #R$A128.
N $7AF5 #UDGTABLE { #ROOM$0A(room-10) } UDGTABLE#
N $7AF5 Each entry is the attribute, the tile and the count.
  $7AF5,$03 #ROOMTILE$A128
L $7AF5,$03,$0103,$02

b $7DFE Room Data: Room #N$0B
@ $7DFE label=Room_Data_Eleven
D $7DFE Room #N($0B), drawn using the tiles at #R$A128.
N $7DFE #UDGTABLE { #ROOM$0B(room-11) } UDGTABLE#
N $7DFE Each entry is the attribute, the tile and the count.
  $7DFE,$03 #ROOMTILE$A128
L $7DFE,$03,$0163,$02

b $8227 Room Data: Room #N$0C
@ $8227 label=Room_Data_Twelve
D $8227 Room #N($0C), drawn using the tiles at #R$A128.
N $8227 #UDGTABLE { #ROOM$0C(room-12) } UDGTABLE#
N $8227 Each entry is the attribute, the tile and the count.
  $8227,$03 #ROOMTILE$A128
L $8227,$03,$010B,$02

b $8548 Room Data: Room #N$0D
@ $8548 label=Room_Data_Thirteen
D $8548 Room #N$0D. Its entry in #R$E86C points one byte before the start of a
. whole entry, so the tiles and counts it reads are out of step, and the room
. doesn't draw properly.
N $8548 The entries line up from #R$8549.
  $8548,$01
  $8549,$03 #ROOMTILE$A128
L $8549,$03,$56
  $864B,$03 #COLOUR(#PEEK(#PC)), tile #N(#PEEK(#PC+$01)), which isn't in
. the tile set, repeated #N(#PEEK(#PC+$02)) times.
  $864E,$03 #COLOUR(#PEEK(#PC)), tile #N(#PEEK(#PC+$01)), which isn't in
. the tile set, repeated #N(#PEEK(#PC+$02)) times.

b $8651 Room Data: Room #N$0E
@ $8651 label=Room_Data_Fourteen
D $8651 Room #N($0E), drawn using the tiles at #R$A128.
N $8651 #UDGTABLE { #ROOM$0E(room-14) } UDGTABLE#
N $8651 Each entry is the attribute, the tile and the count.
  $8651,$03 #ROOMTILE$A128
L $8651,$03,$AB,$02

b $8852 Room Data: Room #N$0F
@ $8852 label=Room_Data_Fifteen
D $8852 Room #N$0F is solid rock: three runs of a blank tile which fill all
. #N$0200 cells.
N $8852 Each entry is the attribute, the tile and the count.
  $8852,$03 #ROOMTILE$A128
L $8852,$03,$03,$02

b $885B Room Data: Room #N$10
@ $885B label=Room_Data_Sixteen
D $885B Room #N($10), drawn using the tiles at #R$A128.
N $885B #UDGTABLE { #ROOM$10(room-16) } UDGTABLE#
N $885B Each entry is the attribute, the tile and the count.
  $885B,$03 #ROOMTILE$A128
L $885B,$03,$DC,$02

b $8AEF Room Data: Room #N$11
@ $8AEF label=Room_Data_Seventeen
D $8AEF Room #N$11 is empty: two runs of #N$0100 blank cells.
N $8AEF Each entry is the attribute, the tile and the count.
  $8AEF,$03 #COLOUR(#PEEK(#PC)), tile #N(#PEEK(#PC+$01)), repeated #N$0100
. times (a count of #N$00).
  $8AF2,$03 #COLOUR(#PEEK(#PC)), tile #N(#PEEK(#PC+$01)), repeated #N$0100
. times (a count of #N$00).

u $8AF5
  $8AF5,$0E

c $8B03 Handle Room Fourteen
@ $8B03 label=Handle_Room_Fourteen
D $8B03 Called every frame while the helicopter is in room #N$0E. Animates the
. second sprite and bounces it around a box whose top left corner is held at
. #R$E80E.
N $8B03 These are the last two bytes of a call to #SKOOLKID$0D6B(CLS), which
. this entry point skips.
  $8B03,$02 These instructions do nothing useful here.
  $8B05,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $8B0A,$06 Copy *#R$EDE7 to *#R$EDE9.
  $8B10,$17 Increment *#R$E80A.
  $8B27,$13 Jump to #R$8B44 if *#R$E80A is not equal to #N$04.
  $8B3A,$0A Write #N$01 to *#R$E80A.
N $8B44 The frame number is now between #N$01 and #N($03), whether or not it
. had to start again.
N $8B44 Point the second sprite at the graphic for the first frame, then
. change it if this is one of the others.
@ $8B44 label=Handle_Room_Fourteen_Frame
  $8B44,$0A Write #N$F8 to *#R$9226.
  $8B4E,$0A Write #N$F9 to *#R$9227.
  $8B58,$13 Jump to #R$8B99 if *#R$E80A is less than or equal to #N$01.
  $8B6B,$0A Write #N($00FA,$04,$04) to *#R$9227.
  $8B75,$24 Write (*#R$E80A multiplied by #N$10) minus #N$18 to *#R$9226.
N $8B99 The graphic is ready, whichever frame it is.
N $8B99 Move the sprite across and up or down, using the two directions it is
. bouncing in.
@ $8B99 label=Handle_Room_Fourteen_Move
  $8B99,$16 Write *#R$E80B minus #N($0002,$04,$04) to *#R$ED34.
  $8BAF,$17 Increase *#R$922A by *#R$ED34.
  $8BC6,$16 Write *#R$E80C minus #N($0002,$04,$04) to *#R$ED34.
  $8BDC,$17 Increase *#R$922B by *#R$ED34.
  $8BF3,$16 Jump to #R$8C13 if *#R$922A is greater than or equal to *#R$E80E.
  $8C09,$0A Write #N$03 to *#R$E80B.
N $8C13 The left edge of the box has been checked.
N $8C13 Now check the right edge, and send the sprite back to the left if it
. has gone past.
@ $8C13 label=Handle_Room_Fourteen_Test_Right
  $8C13,$20 Jump to #R$8C3D if *#R$922A is less than or equal to *#R$E80E plus
. #N$32.
  $8C33,$0A Write #N$01 to *#R$E80B.
N $8C3D The left and right edges have been checked.
N $8C3D Now check the top edge, and send the sprite back down if it has gone
. past.
@ $8C3D label=Handle_Room_Fourteen_Test_Top
  $8C3D,$16 Jump to #R$8C5D if *#R$922B is less than or equal to *#R$E80F.
  $8C53,$0A Write #N$01 to *#R$E80C.
N $8C5D Only the bottom edge is left.
N $8C5D Send the sprite back up if it has gone past.
@ $8C5D label=Handle_Room_Fourteen_Test_Bottom
  $8C5D,$23 Jump to #R$8C8A if *#R$922B is greater than or equal to *#R$E80F
. minus #N$23.
  $8C80,$0A Write #N$03 to *#R$E80C.
@ $8C8A label=Handle_Room_Fourteen_Return
  $8C8A,$01 Return.

u $8C8B
  $8C8B,$15

c $8CA0 Update Sprites
@ $8CA0 label=Update_Sprites
D $8CA0 Updates each of the sprites in the table at #R$9200. Each entry is
. copied into the work area at #R$91C4, updated by #R$8CD1, then copied back.
. The first entry is always the helicopter.
  $8CA0,$06 Set a counter in #REGb for the number of sprites, from *#R$91C3
. (#REGc is also set to #N($00), but it's never used).
  $8CA6,$06 Point #REGhl at the first entry in #R$9200 and #REGde at the work
. area #R$91C4.
  $8CAC,$05 Write #N$01 to *#R$91C2, as this is the helicopter.
@ $8CB1 label=Update_Sprites_Loop
  $8CB1,$03 Stash the counter, the work area and the entry on the stack.
  $8CB4,$05 Copy the #N$19 bytes of the entry into the work area.
  $8CB9,$03 Call #R$8CD1.
  $8CBC,$03 Set the length to #N($0019,$04,$04).
  $8CBF,$02 Restore the entry into #REGde and the work area into #REGhl.
  $8CC1,$02 Copy the work area back to the entry.
  $8CC3,$02 #REGhl now points to the next entry.
  $8CC5,$03 Point #REGde back at the work area #R$91C4.
  $8CC8,$05 Write #N$00 to *#R$91C2, as the rest aren't the helicopter.
  $8CCD,$01 Restore the counter from the stack.
  $8CCE,$02 Decrease the counter by one and loop back to #R$8CB1 until every
. sprite has been updated.
  $8CD0,$01 Return.

c $8CD1 Update Sprite
@ $8CD1 label=Update_Sprite
D $8CD1 Updates the sprite in the work area at #R$91C4, according to its
. state at *#R$91D7:
. #TABLE(default,centre,centre)
. { =h State | =h Meaning }
. { #N$00 | Not on screen }
. { #N$01 | On screen, so redraw it at its new position }
. { #N$02 | Draw it for the first time }
. { #N$03 | Remove it from the screen }
. TABLE#
  $8CD1,$05 Write #N$00 to *#R$91DF.
N $8CD6 The helicopter has its own routine, which also checks for collisions.
  $8CD6,$08 Jump to #R$8E89 if *#R$91C2 shows that this is the helicopter.
N $8CDE State #N($00): the sprite isn't on the screen. If it has been given a
. graphic then change to state #N($02), so it is drawn straight away.
  $8CDE,$07 Jump to #R$8CF4 if the state at *#R$91D7 isn't #N$00.
  $8CE5,$03 Fetch the graphic pointer from *#R$91D1.
  $8CE8,$05 Return if it is #N($FFFF), as there's nothing to show.
  $8CED,$05 Write #N$02 to *#R$91D7.
  $8CF2,$02 Jump to #R$8D2E.
N $8CF4 The sprite has a state other than #N($00), so find out which one.
@ $8CF4 label=Update_Sprite_Test_Remove
  $8CF4,$04 Jump to #R$8D2E if the state isn't #N$03.
N $8CF8 Remove the sprite from the screen. Sprites are drawn using XOR, so
. drawing the old frame again in the same place rubs it out.
@ $8CF8 label=Update_Sprite_Remove
  $8CF8,$05 Write #N$01 to *#R$91DF, so only one copy is drawn.
  $8CFD,$05 Write #N$00 to *#R$91D7.
N $8D02 Only the new frame is going to be drawn, so use the old graphic and the
. old position for it.
  $8D02,$06 Copy the old graphic pointer from *#R$91D8 to *#R$91E5.
  $8D08,$06 Copy the old position from *#R$91D3 to *#R$91D5.
  $8D0E,$03 Call #R$8DB1 to draw over the sprite, which removes it.
N $8D11 Put back the background colour. #R$913A always uses the colour of the
. sprite, so swap the background colour in while it is called.
  $8D11,$06 Keep a copy of the colour of the sprite from *#R$91DA in *#R$91DC.
  $8D17,$06 Copy the background colour from *#R$91DB to *#R$91DA.
  $8D1D,$07 Call #R$9117 to find the attribute address of the sprite at
. *#R$91D5.
  $8D24,$03 Call #R$913A to colour the area with the background colour.
  $8D27,$06 Restore the colour of the sprite from *#R$91DC to *#R$91DA.
  $8D2D,$01 Return.
N $8D2E Both state #N$02 and state #N$01 arrive here, along with sprites which
. have only just been given a graphic.
@ $8D2E label=Update_Sprite_Test_Draw
  $8D2E,$04 Jump to #R$8D53 if the state isn't #N$02.
N $8D32 Draw the sprite for the first time. There is no old frame to remove, so
. only one copy is drawn. Its colour isn't set until the next update.
@ $8D32 label=Update_Sprite_Draw
  $8D32,$08 Write #N$01 to *#R$91D7 and *#R$91DF.
  $8D3A,$09 Copy the graphic pointer from *#R$91D1 to *#R$91E5 and *#R$91C9.
  $8D43,$03 Call #R$8DB1 to draw the sprite.
N $8D46 Remember what was drawn and where, so that it can be removed next
. time.
  $8D46,$06 Copy the new position from *#R$91D5 to *#R$91D3.
  $8D4C,$06 Copy the graphic pointer from *#R$91D1 to *#R$91D8.
  $8D52,$01 Return.
N $8D53 The sprite is already on the screen, so move it to its new position. If
. it no longer has a graphic, remove it instead.
@ $8D53 label=Update_Sprite_Move
  $8D53,$03 Fetch the graphic pointer from *#R$91D1.
  $8D56,$06 Jump to #R$8CF8 if it is #N($FFFF), to remove the sprite instead.
N $8D5C Colour the old area with the background colour, swapping it in for the
. colour of the sprite as before. The address of the new area is worked out at
. the same time.
  $8D5C,$07 Call #R$9117 to find the attribute address of the old position at
. *#R$91D3.
  $8D63,$06 Keep a copy of the colour of the sprite from *#R$91DA in *#R$91DC.
  $8D69,$06 Copy the background colour from *#R$91DB to *#R$91DA.
  $8D6F,$04 Fetch the old position from *#R$91D3 into #REGde.
  $8D73,$02 Stash the attribute address and the old position on the stack.
  $8D75,$07 Call #R$9117 to find the attribute address of the new position at
. *#R$91D5.
  $8D7C,$02 Restore the old position into #REGde and its attribute address into
. #REGbc.
  $8D7E,$01 Stash the new attribute address on the stack.
  $8D7F,$02 Copy the old attribute address into #REGhl.
  $8D81,$03 Call #R$913A to colour the old area with the background colour.
N $8D84 Now colour the new area with the real colour of the sprite.
  $8D84,$01 Restore the new attribute address from the stack.
  $8D85,$06 Restore the colour of the sprite from *#R$91DC to *#R$91DA.
  $8D8B,$07 Call #R$913A to colour the new area, at *#R$91D5, with the colour of
. the sprite.
  $8D92,$03 Fetch the new position from *#R$91D5 into #REGhl, though it isn't
. used.
N $8D95 The colours are done, so swap the old frame for the new one. This time
. both frames are drawn, a byte of each at a time: the old one to rub it out,
. and the new one to show it in its new position.
  $8D95,$06 Copy the old graphic pointer from *#R$91D8 to *#R$91E3.
  $8D9B,$06 Copy the new graphic pointer from *#R$91D1 to *#R$91E5.
  $8DA1,$03 Call #R$8DB1 to remove the old sprite and draw the new one.
N $8DA4 Remember what was drawn and where, so that it can be removed next
. time.
  $8DA4,$06 Copy the new position from *#R$91D5 to *#R$91D3.
  $8DAA,$06 Copy the new graphic pointer from *#R$91D1 to *#R$91D8.
  $8DB0,$01 Return.

c $8DB1 Draw Sprite Pair
@ $8DB1 label=Draw_Sprite_Pair
D $8DB1 Draws the old frame of a sprite at its old position and the new frame
. at its new position, both using XOR, so the old one is removed. If
. *#R$91DF is #N$01 only the new frame is drawn.
  $8DB1,$06 Copy the width and height from *#R$91CD to the counters at *#R$91CB.
  $8DB7,$07 Call #SKOOLKID$22AA(PIXEL_ADD) for the old position at *#R$91D3.
  $8DBE,$06 Write the screen address to *#R$91C4 and the pixel offset to
. *#R$91C6.
  $8DC4,$07 Call #SKOOLKID$22AA(PIXEL_ADD) for the new position at *#R$91D5.
  $8DCB,$06 Write the screen address to *#R$91E7 and the pixel offset to
. *#R$91E9.
  $8DD1,$02 Jump to #R$8DE9.
N $8DD3 Build the collision masks for the pixel offset held at *#R$91C6.
@ $8DD3 label=Make_Masks
  $8DD3,$04 Fetch the pixel offset from *#R$91C6 into #REGb.
  $8DD7,$05 Jump to #R$8DE1 if the pixel offset is #N$00.
@ $8DDC label=Make_Masks_Loop
  $8DDC,$03 Shift a set bit in from the left.
  $8DDF,$02 Decrease the pixel offset by one and loop back to #R$8DDC until it
. is zero.
N $8DE1 A pixel offset of #N$00 needs no shifting, so it joins here.
N $8DE1 Store the mask, along with its opposite.
@ $8DE1 label=Make_Masks_Store
  $8DE1,$03 Write the mask to *#R$91EA.
  $8DE4,$04 Write the inverted mask to *#R$91EB.
  $8DE8,$01 Return.
N $8DE9 Draw one byte of each frame.
@ $8DE9 label=Draw_Sprite_Pair_Loop
  $8DE9,$07 Jump to #R$8E06 if *#R$91DF is #N$01.
  $8DF0,$09 Shift the next byte of the old frame at *#R$91E3 by the old pixel
. offset at *#R$91C6, using #R$9109.
  $8DF9,$0A Rub the old byte off the screen at *#R$91C4.
  $8E03,$03 Move *#R$91C4 on.
N $8E06 There is no old frame to remove when only the new one is being drawn,
. so that case joins here.
N $8E06 Draw a byte of the new frame.
@ $8E06 label=Draw_Sprite_Pair_New
  $8E06,$09 Shift the next byte of the new frame at *#R$91E5 by the new pixel
. offset at *#R$91E9, using #R$9109.
  $8E0F,$0A Draw the new byte on the screen at *#R$91E7.
  $8E19,$03 Move *#R$91E7 on.
  $8E1C,$0E Move both graphic pointers, *#R$91E3 and *#R$91E5, on.
  $8E2A,$04 Decrease the width counter at *#R$91CB by one.
  $8E2E,$02 Jump to #R$8E32 if the row is finished.
  $8E30,$02 Jump to #R$8DE9.
N $8E32 A row of both frames is finished, so move down to the next one.
@ $8E32 label=Draw_Sprite_Pair_Row
  $8E32,$06 Reset the width counter at *#R$91CB from the width at *#R$91CD.
  $8E38,$04 Decrease the height counter at *#R$91CC by one.
  $8E3C,$01 Return if the sprite is finished.
  $8E3D,$0E Take the width counter at *#R$91CB away from *#R$91C4, to move it
. back to the start of the row.
  $8E4B,$08 Move *#R$91E7 back to the start of the row.
  $8E53,$09 Call #R$8E67 to move *#R$91C4 down a pixel line.
  $8E5C,$09 Call #R$8E67 to move *#R$91E7 down a pixel line.
  $8E65,$02 Jump to #R$8DE9.

c $8E67 Find Next Pixel Line
@ $8E67 label=Find_Next_Pixel_Line
D $8E67 Moves a screen buffer address down one pixel line.
R $8E67 HL Screen buffer address
R $8E67 O:HL The address one pixel line below
  $8E67,$01 Fetch the high byte of the screen address.
  $8E68,$02,b$01 Keep only bits 0-2 (the pixel line within the character).
  $8E6A,$04 Jump to #R$8E70 if this is the last pixel line of the character.
  $8E6E,$01 Move down one pixel line.
  $8E6F,$01 Return.
N $8E70 This is the last pixel line of a character, so go to the top line of
. the character below.
@ $8E70 label=Find_Next_Pixel_Line_Row
  $8E70,$01 Fetch the high byte again.
  $8E71,$02,b$01 Keep only bits 3-7, the top pixel line.
  $8E73,$01 Write it back to #REGh.
  $8E74,$01 Fetch the low byte of the screen address.
  $8E75,$02,b$01 Keep only bits 5-7 (the row within the third).
  $8E77,$04 Jump to #R$8E80 if this is the last row in the third of the screen.
  $8E7B,$04 Move down one character row.
  $8E7F,$01 Return.
N $8E80 This is the last row in this third of the screen, so go to the top row
. of the next third.
@ $8E80 label=Find_Next_Pixel_Line_Third
  $8E80,$01 Fetch the low byte again.
  $8E81,$02,b$01 Keep only bits 0-4, the top row.
  $8E83,$01 Write it back to #REGl.
  $8E84,$04 Move on to the next third of the screen.
  $8E88,$01 Return.

c $8E89 Update Helicopter
@ $8E89 label=Update_Helicopter
D $8E89 Updates the helicopter, according to its state at *#R$91D7. Moving
. it also checks for anything else on the screen in the way, and leaves the
. attribute it hit at *#R$91E2.
  $8E89,$06 Return if the state at *#R$91D7 is #N$00.
  $8E8F,$04 Jump to #R$8EB5 if the state isn't #N$03.
N $8E93 Remove the helicopter from the screen.
  $8E93,$05 Write #N$00 to *#R$91D7.
  $8E98,$07 Call #SKOOLKID$22AA(PIXEL_ADD) for the old position at *#R$91D3.
  $8E9F,$06 Write the pixel offset to *#R$91F6 and the screen address to
. *#R$91F4.
  $8EA5,$06 Copy the old graphic pointer from *#R$91D8 to *#R$91F0.
  $8EAB,$06 Copy the width and height from *#R$91CD to the counters at *#R$91CB.
  $8EB1,$03 Call #R$90CA to draw over the helicopter, which removes it.
  $8EB4,$01 Return.
N $8EB5 The helicopter is either being drawn for the first time or moved.
@ $8EB5 label=Update_Helicopter_Test_Draw
  $8EB5,$04 Jump to #R$8EEB if the state isn't #N$02.
N $8EB9 Draw the helicopter for the first time.
  $8EB9,$05 Write #N$01 to *#R$91D7.
  $8EBE,$09 Copy the graphic pointer from *#R$91D1 to *#R$91D8 and *#R$91F0.
  $8EC7,$06 Call #R$91AF to find the screen order of the new position at
. *#R$91D5.
  $8ECD,$03 Write it to *#R$91CF.
  $8ED0,$08 Copy the new position from *#R$91D5 to *#R$91D3.
  $8ED8,$03 Call #SKOOLKID$22AA(PIXEL_ADD) for the new position.
  $8EDB,$06 Write the pixel offset to *#R$91F6 and the screen address to
. *#R$91F4.
  $8EE1,$06 Copy the width and height from *#R$91CD to the counters at *#R$91CB.
  $8EE7,$03 Call #R$90CA to draw the helicopter.
  $8EEA,$01 Return.
N $8EEB Move the helicopter. Both frames are drawn in the same direction
. through the screen, so working from the bottom up when it has moved up, or
. from the top down when it has moved down, means the old frame is always
. removed before the new one is drawn over the same place.
@ $8EEB label=Update_Helicopter_Move
  $8EEB,$06 Call #R$91AF to find the screen order of the new position at
. *#R$91D5.
  $8EF1,$03 Write it to *#R$91FE.
  $8EF4,$0A Jump to #R$8FF7 if it is before the old position at *#R$91CF.
  $8EFE,$04 Fetch the width and height from *#R$91CD into #REGde.
  $8F02,$06 Convert the width into pixels.
  $8F08,$0A Work out the bottom right corner of the new position at *#R$91D5.
  $8F12,$03 Write it to *#R$91FA.
  $8F15,$0A Work out the bottom right corner of the old position at *#R$91D3.
  $8F1F,$03 Write it to *#R$91FC.
  $8F22,$07 Call #SKOOLKID$22AA(PIXEL_ADD) for the old corner at *#R$91FC.
  $8F29,$06 Write the screen address to *#R$91F7 and the pixel offset to
. *#R$91F9.
  $8F2F,$07 Call #SKOOLKID$22AA(PIXEL_ADD) for the new corner at *#R$91FA.
  $8F36,$06 Write the screen address to *#R$91F4 and the pixel offset to
. *#R$91F6.
  $8F3C,$0B Call #R$917C to multiply the width by the height, from *#R$91CD.
  $8F47,$0B Point *#R$91EE at the last byte of the old frame at *#R$91D8.
  $8F52,$0B Point *#R$91F2 at the last byte of the new frame at *#R$91D1.
  $8F5D,$06 Copy the pixel offset from *#R$91F6 to *#R$91C6.
  $8F63,$03 Call #R$8DD3 to build the collision masks for it.
  $8F66,$06 Copy the width and height from *#R$91CD to the counters at *#R$91CB.
@ $8F6C label=Update_Helicopter_Up_Loop
  $8F6C,$09 Shift the previous byte of the old frame at *#R$91EE by the old
. pixel offset at *#R$91F9, using #R$9109.
  $8F75,$04 Move *#R$91EE back.
  $8F79,$0A Rub the old byte off the screen at *#R$91F7.
  $8F83,$03 Move *#R$91F7 back.
  $8F86,$09 Shift the previous byte of the new frame at *#R$91F2 by the new
. pixel offset at *#R$91F6, using #R$9109.
  $8F8F,$04 Move *#R$91F2 back.
  $8F93,$07 Fetch the collision masks from *#R$91EA into #REGbc and the screen
. address from *#R$91F4 into #REGhl.
  $8F9A,$06 Call #R$90B5 if any of the right part of the new byte is already set
. on screen.
  $8FA0,$03 Draw the right part on the screen.
  $8FA3,$01 Move back a byte.
  $8FA4,$06 Call #R$90B5 if any of the left part of the new byte is already set
. on screen.
  $8FAA,$03 Draw the left part on the screen.
  $8FAD,$03 Write the screen address back to *#R$91F4.
  $8FB0,$04 Decrease the width counter at *#R$91CB by one.
  $8FB4,$02 Jump to #R$8F6C until the row is finished.
  $8FB6,$06 Reset the width counter at *#R$91CB from the width at *#R$91CD.
  $8FBC,$04 Decrease the height counter at *#R$91CC by one.
  $8FC0,$02 Jump to #R$8FE4 if the helicopter is finished.
  $8FC2,$0A Add the width counter at *#R$91CB to the address at *#R$91F4, to
. move forward to the end of the row.
  $8FCC,$03 Call #R$9191 to move up a pixel line.
  $8FCF,$03 Write the result back to *#R$91F4.
  $8FD2,$0A Add the width counter at *#R$91CB to the address at *#R$91F7, to
. move forward to the end of the row.
  $8FDC,$03 Call #R$9191 to move up a pixel line.
  $8FDF,$03 Write the result back to *#R$91F7.
  $8FE2,$02 Jump to #R$8F6C.
N $8FE4 The helicopter has been moved. Both directions finish here,
. remembering what was drawn and where, so that it can be removed next time.
@ $8FE4 label=Update_Helicopter_Done
  $8FE4,$06 Copy the screen order from *#R$91FE to *#R$91CF.
  $8FEA,$06 Copy the new position from *#R$91D5 to *#R$91D3.
  $8FF0,$06 Copy the new graphic pointer from *#R$91D1 to *#R$91D8.
  $8FF6,$01 Return.
N $8FF7 The helicopter has moved down, so work from the top down.
@ $8FF7 label=Update_Helicopter_Down
  $8FF7,$06 Copy the new position from *#R$91D5 to *#R$91FA.
  $8FFD,$06 Copy the old position from *#R$91D3 to *#R$91FC.
  $9003,$07 Call #SKOOLKID$22AA(PIXEL_ADD) for the old position at *#R$91FC.
  $900A,$06 Write the screen address to *#R$91F7 and the pixel offset to
. *#R$91F9.
  $9010,$07 Call #SKOOLKID$22AA(PIXEL_ADD) for the new position at *#R$91FA.
  $9017,$06 Write the screen address to *#R$91F4 and the pixel offset to
. *#R$91F6.
  $901D,$06 Copy the old graphic pointer from *#R$91D8 to *#R$91EC.
  $9023,$06 Copy the new graphic pointer from *#R$91D1 to *#R$91F0.
  $9029,$06 Copy the pixel offset from *#R$91F6 to *#R$91C6.
  $902F,$03 Call #R$8DD3 to build the collision masks for it.
  $9032,$06 Copy the width and height from *#R$91CD to the counters at *#R$91CB.
@ $9038 label=Update_Helicopter_Down_Loop
  $9038,$09 Shift the next byte of the old frame at *#R$91EC by the old pixel
. offset at *#R$91F9, using #R$9109.
  $9041,$04 Move *#R$91EC on.
  $9045,$0A Rub the old byte off the screen at *#R$91F7.
  $904F,$03 Move *#R$91F7 on.
  $9052,$09 Shift the next byte of the new frame at *#R$91F0 by the new pixel
. offset at *#R$91F6, using #R$9109.
  $905B,$04 Move *#R$91F0 on.
  $905F,$07 Fetch the collision masks from *#R$91EA into #REGbc and the screen
. address from *#R$91F4 into #REGhl.
  $9066,$06 Call #R$90B5 if any of the left part of the new byte is already set
. on screen.
  $906C,$03 Draw the left part on the screen.
  $906F,$01 Move on a byte.
  $9070,$06 Call #R$90B5 if any of the right part of the new byte is already set
. on screen.
  $9076,$03 Draw the right part on the screen.
  $9079,$03 Write the screen address back to *#R$91F4.
  $907C,$04 Decrease the width counter at *#R$91CB by one.
  $9080,$02 Jump to #R$9038 until the row is finished.
  $9082,$06 Reset the width counter at *#R$91CB from the width at *#R$91CD.
  $9088,$04 Decrease the height counter at *#R$91CC by one.
  $908C,$03 Jump to #R$8FE4 if the helicopter is finished.
  $908F,$0C Take the width counter at *#R$91CB away from the address at
. *#R$91F4, to move back to the start of the row.
  $909B,$03 Call #R$8E67 to move down a pixel line.
  $909E,$03 Write the result back to *#R$91F4.
  $90A1,$0C Take the width counter at *#R$91CB away from the address at
. *#R$91F7, to move back to the start of the row.
  $90AD,$03 Call #R$8E67 to move down a pixel line.
  $90B0,$03 Write the result back to *#R$91F7.
  $90B3,$02 Jump to #R$9038.

c $90B5 Record Collision
@ $90B5 label=Record_Collision
D $90B5 Something is already on the screen where the helicopter is being
. drawn, so note the attribute of that character square at *#R$91E2.
R $90B5 HL Screen buffer address
  $90B5,$02 Stash the screen address and #REGaf on the stack.
  $90B7,$07 Convert the screen address into its attribute address.
  $90BE,$02,b$01 Keep only bits 0-1 (the third of the screen).
  $90C0,$02,b$01 Set bits 3, 4 and 6 for the attribute buffer.
  $90C2,$01 Write it back to #REGh.
  $90C3,$04 Write the attribute to *#R$91E2.
  $90C7,$02 Restore #REGaf and the screen address from the stack.
  $90C9,$01 Return.

c $90CA Draw Sprite
@ $90CA label=Draw_Sprite
D $90CA Draws the frame at *#R$91F0 on to the screen at *#R$91F4 using XOR,
. shifted by the pixel offset at *#R$91F6.
  $90CA,$09 Shift the next byte of the frame at *#R$91F0 by the pixel offset at
. *#R$91F6, using #R$9109.
  $90D3,$04 Move *#R$91F0 on.
  $90D7,$0A Draw the byte on the screen at *#R$91F4.
  $90E1,$03 Move *#R$91F4 on.
  $90E4,$04 Decrease the width counter at *#R$91CB by one.
  $90E8,$02 Jump to #R$90CA until the row is finished.
  $90EA,$06 Reset the width counter at *#R$91CB from the width at *#R$91CD.
  $90F0,$04 Decrease the height counter at *#R$91CC by one.
  $90F4,$01 Return if the sprite is finished.
  $90F5,$0C Take the width counter at *#R$91CB away from the address at
. *#R$91F4, to move back to the start of the row.
  $9101,$03 Call #R$8E67 to move down a pixel line.
  $9104,$03 Write the result back to *#R$91F4.
  $9107,$02 Jump to #R$90CA.

c $9109 Shift Graphic Byte
@ $9109 label=Shift_Graphic_Byte
D $9109 Shifts a byte of a sprite right by its pixel offset.
R $9109 A Pixel offset
R $9109 HL Pointer to the byte
R $9109 O:D The bits which spill into the next byte
R $9109 O:E The shifted byte
  $9109,$03 Fetch the byte into #REGe, and clear #REGd.
  $910C,$03 Return if the pixel offset is #N$00.
  $910F,$01 Set the counter in #REGb.
@ $9110 label=Shift_Graphic_Byte_Loop
  $9110,$04 Shift #REGe right into #REGd.
  $9114,$02 Decrease the counter by one and loop back to #R$9110 until it is
. zero.
  $9116,$01 Return.

c $9117 Find Sprite Attribute Address
@ $9117 label=Find_Sprite_Attribute_Address
D $9117 Converts a sprite position into an attribute buffer address.
R $9117 BC Pixel position (#REGb up from the bottom, #REGc across)
R $9117 O:HL Attribute buffer address
  $9117,$06 Convert the pixel column into a character column.
  $911D,$06 Convert the pixel row into a character row.
  $9123,$04 Count the row down from the top of the screen.
  $9127,$03 Copy the row into #REGde.
  $912A,$08 Call #R$917C to multiply the row by #N($0020,$04,$04).
  $9132,$07 Add #N$5800 (attribute buffer) and the column.
  $9139,$01 Return.

c $913A Colour Sprite
@ $913A label=Colour_Sprite
D $913A Sets the INK of the character squares under a sprite to the colour at
. *#R$91DA, leaving the PAPER alone. An extra row and column are coloured if
. the sprite doesn't line up with the character squares.
R $913A DE Pixel position
R $913A HL Attribute buffer address
  $913A,$09 Convert the height at *#R$91CE into character rows.
  $9143,$01 Copy it into #REGb.
  $9144,$01 Fetch the pixel row.
  $9145,$02,b$01 Keep only bits 0-2.
  $9147,$05 Jump to #R$914D if the sprite lines up with the rows.
  $914C,$01 Colour an extra row.
N $914D The number of rows to colour is now known.
N $914D This loop colours one row at a time.
@ $914D label=Colour_Sprite_Row
  $914D,$01 Stash the row counter on the stack.
  $914E,$04 Fetch the width from *#R$91CD into #REGb.
  $9152,$01 Fetch the pixel column.
  $9153,$02,b$01 Keep only bits 0-2.
  $9155,$02 Jump to #R$9158 if the sprite lines up with the columns.
  $9157,$01 Colour an extra column.
N $9158 The number of columns to colour is now known.
N $9158 This loop colours one character square at a time, moving along the
. row.
@ $9158 label=Colour_Sprite_Column
  $9158,$01 Stash the column counter on the stack.
  $9159,$04 Fetch the colour from *#R$91DA into #REGc.
  $915D,$01 Fetch the attribute.
  $915E,$02,b$01 Keep only bits 3-7.
  $9160,$02 Set the INK and write it back.
  $9162,$01 Move on to the next column.
  $9163,$01 Restore the column counter from the stack.
  $9164,$02 Decrease the column counter by one and loop back to #R$9158 until
. it is zero.
  $9166,$04 Move down to the next row.
  $916A,$06 Fetch the width from *#R$91CD into #REGbc.
  $9170,$01 Fetch the pixel column.
  $9171,$02,b$01 Keep only bits 0-2.
  $9173,$02 Jump to #R$9176 if the sprite lines up with the columns.
  $9175,$01 Add the extra column.
N $9176 The width of the row is now in #REGbc, including the extra column if
. there was one.
N $9176 Take it away, ready to start the next row.
@ $9176 label=Colour_Sprite_Next_Row
  $9176,$02 Move back to the start of the row.
  $9178,$01 Restore the row counter from the stack.
  $9179,$02 Decrease the row counter by one and loop back to #R$914D until it is
. zero.
  $917B,$01 Return.

c $917C Multiply
@ $917C label=Multiply
D $917C Multiplies two numbers together.
R $917C DE First number
R $917C HL Second number
R $917C O:HL The result
  $917C,$02 Copy the second number into #REGbc.
  $917E,$03 Write #N($0000,$04,$04) to #REGhl.
@ $9181 label=Multiply_Loop
  $9181,$04 Shift the lowest bit out of #REGde.
  $9185,$02 Jump to #R$9188 if the bit wasn't set.
  $9187,$01 Add #REGbc to the result.
@ $9188 label=Multiply_Next
  $9188,$04 Double #REGbc.
  $918C,$04 Jump to #R$9181 until #REGde is zero.
  $9190,$01 Return.

c $9191 Find Previous Pixel Line
@ $9191 label=Find_Previous_Pixel_Line
D $9191 Moves a screen buffer address up one pixel line.
R $9191 HL Screen buffer address
R $9191 O:HL The address one pixel line above
  $9191,$01 Fetch the high byte of the screen address.
  $9192,$02,b$01 Keep only bits 0-2 (the pixel line within the character).
  $9194,$02 Jump to #R$9198 if this is the top pixel line of the character.
  $9196,$01 Move up one pixel line.
  $9197,$01 Return.
N $9198 This is the top pixel line of a character, so go to the bottom line of
. the character above.
@ $9198 label=Find_Previous_Pixel_Line_Row
  $9198,$01 Fetch the high byte again.
  $9199,$02,b$01 Set bits 0-2, the bottom pixel line.
  $919B,$01 Write it back to #REGh.
  $919C,$01 Fetch the low byte of the screen address.
  $919D,$02,b$01 Keep only bits 5-7 (the row within the third).
  $919F,$02 Jump to #R$91A6 if this is the top row in the third of the screen.
  $91A1,$04 Move up one character row.
  $91A5,$01 Return.
N $91A6 This is the top row in this third of the screen, so go to the bottom
. row of the previous third.
@ $91A6 label=Find_Previous_Pixel_Line_Third
  $91A6,$01 Fetch the low byte again.
  $91A7,$02,b$01 Set bits 5-7, the bottom row.
  $91A9,$01 Write it back to #REGl.
  $91AA,$04 Move back to the previous third of the screen.
  $91AE,$01 Return.

c $91AF Calculate Screen Order
@ $91AF label=Calculate_Screen_Order
D $91AF Converts a sprite position into a number which increases down the
. screen, so two positions can be compared.
R $91AF HL Pixel position (#REGh up from the bottom, #REGl across)
R $91AF O:HL The row down from the top multiplied by #N($20), plus the column
  $91AF,$02 Set a counter in #REGb.
  $91B1,$05 Copy the column into #REGde.
  $91B6,$04 Count the row down from the top of the screen, in #REGh.
@ $91BA label=Calculate_Screen_Order_Loop
  $91BA,$04 Divide #REGhl by two.
  $91BE,$02 Decrease the counter by one and loop back to #R$91BA until it is
. zero.
  $91C0,$01 Add the column.
  $91C1,$01 Return.

g $91C2 Sprite Helicopter Flag
@ $91C2 label=Sprite_Helicopter_Flag
D $91C2 #N$01 while #R$8CA0 is updating the helicopter, #N$00 for the other
. sprites.
B $91C2,$01

g $91C3 Sprite Count
@ $91C3 label=Sprite_Count
D $91C3 The number of sprites in #R$9200 which #R$8CA0 updates.
B $91C3,$01

g $91C4 Sprite Work Area
@ $91C4 label=Sprite_Work
D $91C4 #R$8CA0 copies each entry of #R$9200 here while it is updated.
W $91C4,$02 The screen address of the sprite.
@ $91C6 label=Sprite_Work_Shift
B $91C6,$01 The pixel offset of the sprite within the byte.
W $91C7,$02 Unused.
@ $91C9 label=Sprite_Work_Graphic_Copy
W $91C9,$02 A copy of the graphic pointer.
@ $91CB label=Sprite_Work_Width_Counter
B $91CB,$01 Width counter.
@ $91CC label=Sprite_Work_Height_Counter
B $91CC,$01 Height counter.
@ $91CD label=Sprite_Work_Width
B $91CD,$01 Width in bytes.
@ $91CE label=Sprite_Work_Height
B $91CE,$01 Height in pixel lines.
@ $91CF label=Sprite_Work_Order
W $91CF,$02 Screen order of the position (see #R$91AF).
@ $91D1 label=Sprite_Work_Graphic
W $91D1,$02 Graphic pointer, or #N$FFFF for none.
@ $91D3 label=Sprite_Work_Old_Position
W $91D3,$02 Old position (#REGc across, #REGb up from the bottom).
@ $91D5 label=Sprite_Work_New_Position
W $91D5,$02 New position (#REGc across, #REGb up from the bottom).
@ $91D7 label=Sprite_Work_State
B $91D7,$01 State (see #R$8CD1).
@ $91D8 label=Sprite_Work_Old_Graphic
W $91D8,$02 Old graphic pointer.
@ $91DA label=Sprite_Work_Colour
B $91DA,$01 Colour (INK).
@ $91DB label=Sprite_Work_Background
B $91DB,$01 Background colour (INK).
@ $91DC label=Sprite_Work_Saved_Colour
B $91DC,$01 Saved colour.

u $91DD
  $91DD,$02

g $91DF Sprite Single Draw
@ $91DF label=Sprite_Single_Draw
D $91DF #N$01 when #R$8DB1 only draws the new frame of a sprite.
B $91DF,$01

u $91E0
  $91E0,$02

g $91E2 Collision Attribute
@ $91E2 label=Collision_Attribute
D $91E2 The attribute of whatever the helicopter last ran into, or #N$FF for
. nothing. #R$DFA9 sets it to #N$FF before calling #R$8CA0, then checks it.
B $91E2,$01

g $91E3 Sprite Old Frame Pointer
@ $91E3 label=Sprite_Old_Frame_Pointer
D $91E3 The next byte of the old frame that #R$8DB1 removes.
W $91E3,$02

g $91E5 Sprite New Frame Pointer
@ $91E5 label=Sprite_New_Frame_Pointer
D $91E5 The next byte of the new frame that #R$8DB1 draws.
W $91E5,$02

g $91E7 Sprite New Screen Address
@ $91E7 label=Sprite_New_Screen_Address
D $91E7 Where #R$8DB1 draws the next byte of the new frame.
W $91E7,$02

g $91E9 Sprite New Shift
@ $91E9 label=Sprite_New_Shift
D $91E9 The pixel offset of the new frame.
B $91E9,$01

g $91EA Collision Mask
@ $91EA label=Collision_Mask
D $91EA Built by #R$8DD3, the bits of the screen byte which the left
. part of a shifted byte covers.
B $91EA,$01

g $91EB Collision Mask Inverted
@ $91EB label=Collision_Mask_Inverted
D $91EB The bits of the screen byte which the right part of a shifted byte
. covers.
B $91EB,$01

g $91EC Helicopter Old Frame Pointer
@ $91EC label=Helicopter_Old_Frame_Pointer
D $91EC The next byte of the old frame of the helicopter, when it moves down.
W $91EC,$02

g $91EE Helicopter Old Frame End
@ $91EE label=Helicopter_Old_Frame_End
D $91EE The next byte of the old frame of the helicopter, when it moves up.
W $91EE,$02

g $91F0 Helicopter Frame Pointer
@ $91F0 label=Helicopter_Frame_Pointer
D $91F0 The next byte of the new frame of the helicopter.
W $91F0,$02

g $91F2 Helicopter Frame End
@ $91F2 label=Helicopter_Frame_End
D $91F2 The next byte of the new frame of the helicopter, when it moves up.
W $91F2,$02

g $91F4 Helicopter Screen Address
@ $91F4 label=Helicopter_Screen_Address
D $91F4 Where the next byte of the new frame of the helicopter is drawn.
W $91F4,$02

g $91F6 Helicopter Shift
@ $91F6 label=Helicopter_Shift
D $91F6 The pixel offset of the new frame of the helicopter.
B $91F6,$01

g $91F7 Helicopter Old Screen Address
@ $91F7 label=Helicopter_Old_Screen_Address
D $91F7 Where the next byte of the old frame of the helicopter is removed.
W $91F7,$02

g $91F9 Helicopter Old Shift
@ $91F9 label=Helicopter_Old_Shift
D $91F9 The pixel offset of the old frame of the helicopter.
B $91F9,$01

g $91FA Helicopter New Corner
@ $91FA label=Helicopter_New_Corner
D $91FA The corner of the new position that drawing starts from.
W $91FA,$02

g $91FC Helicopter Old Corner
@ $91FC label=Helicopter_Old_Corner
D $91FC The corner of the old position that removing starts from.
W $91FC,$02

g $91FE Helicopter New Order
@ $91FE label=Helicopter_New_Order
D $91FE The screen order of the new position (see #R$91AF).
W $91FE,$02

g $9200 Sprite Table
@ $9200 label=Sprite_Table
D $9200 Three entries of #N$19 bytes, laid out as the work area at #R$91C4. The
. first is always the helicopter.
N $9200 The helicopter sprite.
W $9200,$02 The screen address of the sprite.
B $9202,$01 The pixel offset of the sprite within the byte.
W $9203,$02 Unused.
W $9205,$02 A copy of the graphic pointer.
B $9207,$01 Width counter.
B $9208,$01 Height counter.
B $9209,$01 Width in bytes.
B $920A,$01 Height in pixel lines.
W $920B,$02 Screen order of the position (see #R$91AF).
B $920D,$01 Low byte of the graphic pointer.
B $920E,$01 High byte of the graphic pointer.
W $920F,$02 Old position (#REGc across, #REGb up from the bottom).
B $9211,$01 Low byte of the new position (the column).
B $9212,$01 High byte of the new position (the pixel line up from the bottom).
B $9213,$01 State (see #R$8CD1).
W $9214,$02 Old graphic pointer.
B $9216,$01 Colour (INK).
B $9217,$01 Background colour (INK).
B $9218,$01 Saved colour.
N $9219 The second sprite.
@ $9219 label=Sprite_Second
W $9219,$02 The screen address of the sprite.
B $921B,$01 The pixel offset of the sprite within the byte.
W $921C,$02 Unused.
W $921E,$02 A copy of the graphic pointer.
B $9220,$01 Width counter.
B $9221,$01 Height counter.
B $9222,$01 Width in bytes.
B $9223,$01 Height in pixel lines.
W $9224,$02 Screen order of the position (see #R$91AF).
B $9226,$01 Low byte of the graphic pointer.
B $9227,$01 High byte of the graphic pointer.
W $9228,$02 Old position (#REGc across, #REGb up from the bottom).
B $922A,$01 Low byte of the new position (the column).
B $922B,$01 High byte of the new position (the pixel line up from the bottom).
B $922C,$01 State (see #R$8CD1).
W $922D,$02 Old graphic pointer.
B $922F,$01 Colour (INK).
B $9230,$01 Background colour (INK).
B $9231,$01 Saved colour.
N $9232 The third sprite.
@ $9232 label=Sprite_Third
W $9232,$02 The screen address of the sprite.
B $9234,$01 The pixel offset of the sprite within the byte.
W $9235,$02 Unused.
W $9237,$02 A copy of the graphic pointer.
B $9239,$01 Width counter.
B $923A,$01 Height counter.
B $923B,$01 Width in bytes.
B $923C,$01 Height in pixel lines.
W $923D,$02 Screen order of the position (see #R$91AF).
B $923F,$01 Low byte of the graphic pointer.
B $9240,$01 High byte of the graphic pointer.
W $9241,$02 Old position (#REGc across, #REGb up from the bottom).
B $9243,$01 Low byte of the new position (the column).
B $9244,$01 High byte of the new position (the pixel line up from the bottom).
B $9245,$01 State (see #R$8CD1).
W $9246,$02 Old graphic pointer.
B $9248,$01 Colour (INK).
B $9249,$01 Background colour (INK).
B $924A,$01 Saved colour.

u $924B
  $924B,$06

c $9251 Add To Score
@ $9251 label=Add_To_Score
D $9251 Adds *#R$EC2C to the score (or, when *#R$ED2C is #N($0A) or more, to
. the bonus) and prints it as four digits at row *#R$ED34, column *#R$ED2C plus
. one.
N $9251 The score is kept in #SKOOLKID$5C80(PR_CC), and the bonus in
. #SKOOLKID$5C38(RASP) and #SKOOLKID$5C39(PIP), as the game makes no other use
. of them.
N $9251 These are the last two bytes of a call to #SKOOLKID$0D6B(CLS), which
. this entry point skips.
  $9251,$02 These instructions do nothing useful here.
  $9253,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $9258,$06 Copy *#R$EDE7 to *#R$EDE9.
  $925E,$10 Jump to #R$9271 if *#R$ED2C is greater than or equal to
. #N($000A,$04,$04).
  $926E,$03 Jump to #R$927A.
N $9271 The column is #N($0A) or more, so this is the bonus.
@ $9271 label=Add_To_Score_Bonus
  $9271,$06 Write #SKOOLKID$5C38(RASP) to *#R$ECFC.
  $9277,$03 Jump to #R$9280.
N $927A The column is less than #N($0A), so this is the score.
@ $927A label=Add_To_Score_Score
  $927A,$06 Write #SKOOLKID$5C80(PR_CC) to *#R$ECFC.
N $9280 The score and the bonus both continue here, with *#R$ECFC holding the
. address of the one to change.
N $9280 Add the points to it and store the new total, then get ready to print
. it.
@ $9280 label=Add_To_Score_Add
  $9280,$2E Increase *#R$EC2C by the byte at *#R$ECFC plus (*(*#R$ECFC plus
. #N($0001,$04,$04)) multiplied by #N$0100).
  $92AE,$29 Write *#R$EC2C minus (#N$0100 multiplied by the high byte of
. *#R$EC2C) to the address held in *#R$ECFC.
  $92D7,$1C Write the high byte of *#R$EC2C to *(*#R$ECFC plus #N$01).
  $92F3,$0A Write #N$AB to *#SKOOLKID$5C36(CHARS)+#N$01.
  $92FD,$0A Write #N$50 to *#SKOOLKID$5C36(CHARS).
  $9307,$06 Write #N($0001,$04,$04) to *#R$EC34.
  $930D,$06 Write #N$03E8 to *#R$EC3C.
N $9313 This loop prints one digit at a time, starting with the thousands.
@ $9313 label=Add_To_Score_Digit
  $9313,$10 Write *#R$EC2C divided by *#R$EC3C to *#R$EC44.
  $9323,$36 Print at row *#R$ED34, column *#R$ED2C plus *#R$EC34, PAPER
. #INK($00), character #N$20 plus *#R$EC44.
  $9359,$1B Decrease *#R$EC2C by *#R$EC44 multiplied by *#R$EC3C.
  $9374,$10 Write *#R$EC3C divided by #N($000A,$04,$04) to *#R$EC3C.
  $9384,$0E Increment *#R$EC34.
  $9392,$10 Jump to #R$93A5 if *#R$EC34 is greater than or equal to
. #N($0005,$04,$04).
  $93A2,$03 Jump to #R$9313.
N $93A5 All four digits have been printed.
@ $93A5 label=Add_To_Score_Return
  $93A5,$01 Return.

u $93A6
  $93A6,$02

b $93A8 Graphics: Glow
@ $93A8 label=Graphics_Glow
D $93A8 Five frames of attributes which #R$C1E5 pokes into the attribute buffer
. in room #N($0A), to make a glow that grows and shrinks. Each frame is the
. number of rows followed by #N$0D attributes for each row.
N $93A8 #UDGTABLE(default,centre,centre,centre,centre,centre)
. { #GLOW$93A8(glow-1)
. | #GLOW$93B6(glow-2)
. | #GLOW$93DE(glow-3)
. | #GLOW$9421(glow-4)
. | #GLOW$947D(glow-5) }
. UDGTABLE#
N $93A8 Frame #N$01.
  $93A8,$01 Number of rows.
  $93A9,$0D,$0D
N $93B6 Frame #N$02.
  $93B6,$01 Number of rows.
  $93B7,$27,$0D
N $93DE Frame #N$03.
  $93DE,$01 Number of rows.
  $93DF,$41,$0D
  $9420,$01 Unused.
N $9421 Frame #N$04.
  $9421,$01 Number of rows.
  $9422,$5B,$0D
N $947D Frame #N$05.
  $947D,$01 Number of rows.
  $947E,$74,$0D

g $94F2 Glow Frame Table
@ $94F2 label=Glow_Frame_Table
D $94F2 The frames shown by #R$C1E5, in order. The first byte of this table is
. also the last attribute of #R$93A8(frame #N$05), which ends one byte short.
W $94F2,$12,$02

u $9504
  $9504,$34

b $9538 Graphics: Tile Set One
@ $9538 label=Graphics_Tile_Set_One
D $9538 The tiles for rooms #N($01), #N($02), #N($03) and #N($04), for
. characters #N$20 to #N$DE. #R$602D points *#SKOOLKID$5C36(CHARS) #N$0100 bytes
. before them.
  $9538,$08 #N((#PC-$9538)/$08+$20): #UDG(#PC)
L $9538,$08,$BF

b $9B30 Graphics: Tile Set Two
@ $9B30 label=Graphics_Tile_Set_Two
D $9B30 The tiles for rooms #N($05), #N($06), #N($07) and #N($08), for
. characters #N$20 to #N$DE. #R$602D points *#SKOOLKID$5C36(CHARS) #N$0100 bytes
. before them.
  $9B30,$08 #N((#PC-$9B30)/$08+$20): #UDG(#PC)
L $9B30,$08,$BF

b $A128 Graphics: Tile Set Three
@ $A128 label=Graphics_Tile_Set_Three
D $A128 The tiles for rooms #N$09 to #N($11), for characters #N$20 to #N$DE. The
. second half of the last tile is also the first half of #R$A71C. #R$602D points
. *#SKOOLKID$5C36(CHARS) #N$0100 bytes before them.
  $A128,$08 #N((#PC-$A128)/$08+$20): #UDG(#PC)
L $A128,$08,$BE
  $A718,$04 #N((#PC-$A128)/$08+$20): #UDG(#PC)
. the second half is the first half of #R$A71C.

b $A71C Graphics: Moving Wall
@ $A71C label=Graphics_Moving_Wall
D $A71C The tile printed by #R$A942 and #R$A98A, which point
. *#SKOOLKID$5C36(CHARS) #N$0100 bytes before it and print spaces.
N $A71C #UDGTABLE
. { #UDGARRAY3,$4D,$04($A71C;$A71C;$A71C;$A71C;$A71C;$A71C)(moving-wall) }
. UDGTABLE#
  $A71C,$08,b$01

u $A724
  $A724,$0C

c $A730 Explode Helicopter
@ $A730 label=Explode_Helicopter
D $A730 Shows the four frames of the explosion in place of the helicopter,
. with a crackle from the speaker after each one.
N $A730 #HTML(#AUDIO0(explosion.wav)(#INCLUDE(Explosion)))
  $A730,$06 Point the helicopter graphic at *#R$9200(#N$920D) at #R$BF20(frame
. #N$01).
  $A736,$04 Stash the frame number on the stack.
  $A73A,$03 Set the length of the crackle to #N$07D0.
  $A73D,$02 Jump to #R$A76C.
N $A73F Frame #N$02.
@ $A73F label=Explode_Helicopter_Frame_Two
  $A73F,$06 Point the helicopter graphic at *#R$9200(#N$920D) at #R$BF60(frame
. #N$02).
  $A745,$04 Stash the frame number on the stack.
  $A749,$03 Set the length of the crackle to #N$076C.
  $A74C,$02 Jump to #R$A76C.
N $A74E Frame #N$03.
@ $A74E label=Explode_Helicopter_Frame_Three
  $A74E,$06 Point the helicopter graphic at *#R$9200(#N$920D) at #R$BFA0(frame
. #N$03).
  $A754,$04 Stash the frame number on the stack.
  $A758,$03 Set the length of the crackle to #N$07D0.
  $A75B,$02 Jump to #R$A76C.
N $A75D Frame #N$04.
@ $A75D label=Explode_Helicopter_Frame_Four
  $A75D,$06 Point the helicopter graphic at *#R$9200(#N$920D) at #R$BFE0(frame
. #N$04).
  $A763,$04 Stash the frame number on the stack.
  $A767,$03 Set the length of the crackle to #N$0834.
  $A76A,$02 Jump to #R$A76C.
N $A76C Draw the frame, then play the crackle.
@ $A76C label=Explode_Helicopter_Draw
  $A76C,$01 Stash the length of the crackle on the stack.
  $A76D,$03 Call #R$8CA0.
  $A770,$01 Restore the length of the crackle from the stack.
N $A771 The crackle sends the top bit of each byte of the ROM, counting down
. from the length, to the speaker.
@ $A771 label=Explode_Helicopter_Crackle
  $A771,$01 Decrease the counter by one.
  $A772,$0A Fetch the border colour from *#SKOOLKID$5C48(BORDCR) into #REGc.
  $A77C,$05 Jump to #R$A786 if bit 7 of the ROM byte is reset.
  $A781,$03 Set the border colour with the speaker off.
  $A784,$02 Jump to #R$A78B.
N $A786 The top bit of the ROM byte is set, so turn the speaker on.
@ $A786 label=Explode_Helicopter_Speaker
  $A786,$05 Set the border colour with the speaker on.
@ $A78B label=Explode_Helicopter_Next
  $A78B,$04 Send it to the border again.
  $A78F,$04 Jump to #R$A771 until the counter is zero.
  $A793,$01 Restore the frame number from the stack.
  $A794,$05 Jump to #R$A73F if this was frame #N$01.
  $A799,$04 Jump to #R$A74E if this was frame #N$02.
  $A79D,$04 Jump to #R$A75D if this was frame #N$03.
  $A7A1,$01 Return.

u $A7A2
  $A7A2,$0B

c $A7AD Clear Playing Area
@ $A7AD label=Clear_Playing_Area
D $A7AD Clears the top two thirds of the screen, above the control panel.
  $A7AD,$06 Set a pointer to #N$5800 (attribute buffer) and a counter in #REGbc.
N $A7B3 This loop clears one attribute at a time.
@ $A7B3 label=Clear_Playing_Area_Attributes
  $A7B3,$02 Write #COLOUR$00 to the attribute buffer.
  $A7B5,$02 Increase the counter and move on to the next attribute.
  $A7B7,$05 Jump to #R$A7B3 until #N$0200 attributes have been cleared.
  $A7BC,$01 No operation.
  $A7BD,$06 Set a pointer to #N$4000 (screen buffer) and a counter in #REGbc.
N $A7C3 This loop clears one byte of the screen at a time.
@ $A7C3 label=Clear_Playing_Area_Screen
  $A7C3,$02 Write #N$00 to the screen buffer.
  $A7C5,$02 Increase the counter and move on to the next byte.
  $A7C7,$05 Jump to #R$A7C3 until #N$1000 bytes have been cleared.
  $A7CC,$01 Write #N$00 to #REGa.
  $A7CD,$01 Return.

u $A7CE
  $A7CE,$2A

c $A7F8 Cycle Lights
@ $A7F8 label=Cycle_Lights
D $A7F8 Cycles the INK of the six character squares at #N$5937 (attribute
. buffer) through the colours, with a rising tone for each step, until the
. third square has #INK$07 INK. Called at the start of each game.
N $A7F8 #HTML(#AUDIO0(cycle-lights.wav)(#INCLUDE(CycleLights)))
  $A7F8,$03 Point #REGhl at #N$5937 (attribute buffer).
  $A7FB,$02 Set a row counter in #REGb.
N $A7FD This loop changes one row of lights at a time.
@ $A7FD label=Cycle_Lights_Row
  $A7FD,$01 Stash the row counter on the stack.
  $A7FE,$02 Set a column counter in #REGb.
N $A800 This loop changes one light at a time, moving along the row.
@ $A800 label=Cycle_Lights_Column
  $A800,$02 Fetch the attribute and increase it by one.
  $A802,$02,b$01 Keep only bits 0-2, the INK.
  $A804,$02 Write it back, and move on to the next square.
  $A806,$02 Decrease the column counter by one and loop back to #R$A800 until it
. is zero.
  $A808,$02,b$01 Keep only bits 0-2.
  $A80A,$04 Jump to #R$A834 if the last INK is #INK$07.
  $A80E,$04 Move down to the next row.
  $A812,$01 Restore the row counter from the stack.
  $A813,$02 Decrease the row counter by one and loop back to #R$A7FD until it is
. zero.
N $A815 Work out the pitch of the tone from the last INK.
  $A815,$19 #REGbc=(#N$0F-#REGa+#N$01)*#N$10.
  $A82E,$01 Stash the attribute pointer on the stack.
  $A82F,$02 Jump to #R$A836.
N $A831 The tone has finished, so start the next step.
@ $A831 label=Cycle_Lights_Next
  $A831,$01 Restore the attribute pointer from the stack.
  $A832,$02 Jump to #R$A7F8.
N $A834 The lights have reached the last colour, so stop here.
@ $A834 label=Cycle_Lights_Done
  $A834,$01 Discard the row counter from the stack.
  $A835,$01 Return.
N $A836 Play the tone, using the pitch as both the delay and the number of
. cycles.
@ $A836 label=Cycle_Lights_Tone
  $A836,$02 Stash the attribute pointer and the pitch on the stack.
@ $A838 label=Cycle_Lights_Tone_Loop
  $A838,$09 Fetch the border colour from *#SKOOLKID$5C48(BORDCR).
  $A841,$02 Set the speaker bit.
  $A843,$02 Fetch the pitch as the delay.
  $A845,$03 Send it to the speaker.
N $A848 Wait with the speaker on.
N $A848 The length of the wait sets the pitch.
@ $A848 label=Cycle_Lights_Tone_On
  $A848,$01 Decrease the delay by one.
  $A849,$04 Jump to #R$A848 until the delay is zero.
  $A84D,$03 Reset the speaker bit.
  $A850,$02 Fetch the pitch as the delay.
  $A852,$03 Send it to the speaker.
N $A855 Wait for the same time again with the speaker off, to finish the
. cycle.
@ $A855 label=Cycle_Lights_Tone_Off
  $A855,$01 Decrease the delay by one.
  $A856,$04 Jump to #R$A855 until the delay is zero.
  $A85A,$03 Decrease the cycle counter by one.
  $A85D,$04 Jump to #R$A838 until the cycle counter is zero.
  $A861,$02 Restore the cycle counter and the attribute pointer from the stack.
  $A863,$02 Jump to #R$A831.

u $A865
  $A865,$29

c $A88E Wait For Key
@ $A88E label=Wait_For_Key
D $A88E Waits one second, then waits up to ten more seconds for a key to be
. pressed.
R $A88E O:F Z set if no key was pressed
  $A88E,$02 Set a counter in #REGb for #N$32 frames.
  $A890,$01 Enable interrupts.
N $A891 This loop waits for a second, whether or not a key is pressed.
@ $A891 label=Wait_For_Key_Delay
  $A891,$01 Wait for the next frame.
  $A892,$02 Decrease the counter by one and loop back to #R$A891 until it is
. zero.
  $A894,$03 Set a counter in #REGhl for #N$01F4 frames.
@ $A897 label=Wait_For_Key_Loop
  $A897,$01 Wait for the next frame.
  $A898,$05 Read every half-row of the keyboard.
  $A89D,$02,b$01 Keep only bits 0-4.
  $A89F,$03 Return if any key is pressed.
  $A8A2,$01 Decrease the counter by one.
  $A8A3,$06 Jump to #R$A897 until the counter is zero.
  $A8A9,$01 Return.

c $A8AA Test Pause
@ $A8AA label=Test_Pause
D $A8AA Pauses the game while SPACE is pressed, until a key other than SPACE
. is pressed.
  $A8AA,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$7F | SPACE | SYM SHIFT | M | N | B }
. TABLE#
  $A8AF,$03 Return if SPACE isn't pressed.
  $A8B2,$04 Wait for four frames.
@ $A8B6 label=Test_Pause_Loop
  $A8B6,$05 Read every half-row of the keyboard.
  $A8BB,$02,b$01 Keep only bits 0-4.
  $A8BD,$04 Jump to #R$A8AA if any key is pressed.
  $A8C1,$02 Jump to #R$A8B6.

c $A8C3 Close Barrier
@ $A8C3 label=Close_Barrier
D $A8C3 Changes six tiles in the data for #R$7AF5(room #N$0A) to a solid
. #COLOUR$07 barrier.
  $A8C3,$14 Write #COLOUR$07 to the attribute of each tile.
  $A8D7,$14 Write #N$20 to the character of each tile.
  $A8EB,$01 Return.

c $A8EC Open Barrier
@ $A8EC label=Open_Barrier
D $A8EC Changes six tiles in the data for #R$7AF5(room #N$0A) back to the
. #COLOUR$4D tile #N$39.
  $A8EC,$14 Write #COLOUR$4D to the attribute of each tile.
  $A900,$14 Write #N$39 to the character of each tile.
  $A914,$01 Return.

u $A915
  $A915,$05

b $A91A Graphics: Scientist
@ $A91A label=Graphics_Scientist
D $A91A The third sprite, two bytes wide and #N$10 pixel lines high, which waits
. in room #N$0E for #R$B8C4 to pick it up.
N $A91A #UDGTABLE
. { #UDGARRAY2,$45,$04,$02($A91A-$A92B-$01-$10)(scientist) }
. UDGTABLE#
  $A91A,$20,$02

u $A93A
  $A93A,$08

c $A942 Handle Room Two
@ $A942 label=Handle_Room_Two
D $A942 Called every frame while the helicopter is in room #N$02. Every
. third time, draws another row of #R$A71C, five tiles wide at column
. #N($0E), one row higher than the last, from row #N$0A up to row #N$04. Then,
. after a long pause, it starts again from row #N$0A.
  $A942,$06 Point *#SKOOLKID$5C36(CHARS) #N$0100 bytes before #R$A71C, so a
. space
. prints it.
  $A948,$07 Jump to #R$A954 if the delay at *#R$FFFD is zero.
  $A94F,$04 Decrease the delay at *#R$FFFD by one.
  $A953,$01 Return.
N $A954 Draw the next row.
@ $A954 label=Handle_Room_Two_Draw
  $A954,$05 Write #N$02 to *#R$FFFD.
  $A959,$0A Print AT *#R$FFFC, #N$0E.
  $A963,$02 Set a counter in #REGb for #N$05 tiles.
  $A965,$05 Write #COLOUR$4D to *#SKOOLKID$5C8F(ATTR_T).
@ $A96A label=Handle_Room_Two_Loop
  $A96A,$01 Stash the counter on the stack.
  $A96B,$03 Print a space.
  $A96E,$01 Restore the counter from the stack.
  $A96F,$02 Decrease the counter by one and loop back to #R$A96A until it is
. zero.
  $A971,$04 Fetch the row from *#R$FFFC and move up by one.
  $A975,$04 Jump to #R$A980 unless the top row has been drawn.
  $A979,$05 Write #N$DC to *#R$FFFD.
  $A97E,$02 Start again from row #N$0A.
N $A980 The next row has been chosen, whether it is one higher or back at the
. start.
N $A980 Keep it for next time, and put the font back to normal.
@ $A980 label=Handle_Room_Two_Row
  $A980,$03 Write the row to *#R$FFFC.
  $A983,$06 Point *#SKOOLKID$5C36(CHARS) back at #N$3C00.
  $A989,$01 Return.

c $A98A Handle Room Three
@ $A98A label=Handle_Room_Three
D $A98A Called every frame while the helicopter is in room #N$03. Every
. other time, draws another column of #R$A71C, three tiles high at rows
. #N($07), #N$08 and #N($09), one column further right than the last, from
. column #N$00 across to column #N$1F. Then, after a long pause, it starts
. again from column #N$00.
  $A98A,$06 Point *#SKOOLKID$5C36(CHARS) #N$0100 bytes before #R$A71C, so a
. space
. prints it.
  $A990,$07 Jump to #R$A99C if the delay at *#R$FFFB is zero.
  $A997,$04 Decrease the delay at *#R$FFFB by one.
  $A99B,$01 Return.
N $A99C Draw the next column.
@ $A99C label=Handle_Room_Three_Draw
  $A99C,$05 Write #N$01 to *#R$FFFB.
  $A9A1,$02 Set a counter in #REGb for #N$03 tiles.
  $A9A3,$05 Write #COLOUR$4D to *#SKOOLKID$5C8F(ATTR_T).
@ $A9A8 label=Handle_Room_Three_Loop
  $A9A8,$01 Stash the counter on the stack.
  $A9A9,$0B Print AT #N$0A-#REGb, *#R$FFFA.
  $A9B4,$03 Print a space.
  $A9B7,$01 Restore the counter from the stack.
  $A9B8,$02 Decrease the counter by one and loop back to #R$A9A8 until it is
. zero.
  $A9BA,$04 Fetch the column from *#R$FFFA and move right by one.
  $A9BE,$04 Jump to #R$A9C9 unless the last column has been drawn.
  $A9C2,$05 Write #N$96 to *#R$FFFB.
  $A9C7,$02 Start again from column #N$00.
N $A9C9 The next column has been chosen, whether it is one further right or
. back at the start.
N $A9C9 Keep it for next time.
@ $A9C9 label=Handle_Room_Three_Column
  $A9C9,$03 Write the column to *#R$FFFA.
  $A9CC,$01 Return.

u $A9CD
  $A9CD,$23

b $A9F0 Graphics: Room Ten Animation
@ $A9F0 label=Graphics_Room_Ten_Animation
D $A9F0 Eight frames of four tiles each, drawn by #R$C1E5 as characters #N$21 to
. #N$40 with *#SKOOLKID$5C36(CHARS) pointing #N$0108 bytes before them.
N $A9F0 #UDGTABLE(default,centre,centre,centre,centre)
. { #UDGARRAY2,$07,$04($A9F0-$AA08-$08)(room-ten-1)
. | #UDGARRAY2,$07,$04($AA10-$AA28-$08)(room-ten-2)
. | #UDGARRAY2,$07,$04($AA30-$AA48-$08)(room-ten-3)
. | #UDGARRAY2,$07,$04($AA50-$AA68-$08)(room-ten-4) }
. { #UDGARRAY2,$07,$04($AA70-$AA88-$08)(room-ten-5)
. | #UDGARRAY2,$07,$04($AA90-$AAA8-$08)(room-ten-6)
. | #UDGARRAY2,$07,$04($AAB0-$AAC8-$08)(room-ten-7)
. | #UDGARRAY2,$07,$04($AAD0-$AAE8-$08)(room-ten-8) }
. UDGTABLE#
  $A9F0,$08 #N((#PC-$A9F0)/$08+$21): #UDG(#PC)
L $A9F0,$08,$20,$02

u $AAF0
  $AAF0,$08

b $AAF8 Graphics: Control Panel
@ $AAF8 label=Graphics_Control_Panel
D $AAF8 The tiles for #R$5B00, for characters #N$20 to #N($60), which #R$C0AA
. prints with *#SKOOLKID$5C36(CHARS) pointing #N$0100 bytes before them. The
. digits, at #R$AAF8(#N$AC50), are also used by #R$9251 to print the score.
N $AAF8 #UDGTABLE { #SIM(start=$C0AA,stop=$C1E0,iy=$5C3A,sp=$5DC0)#SCR$02,$00,$10,$20,$06(control-panel-tiles) } UDGTABLE#
  $AAF8,$08 #UDG(#PC) Character #N((#PC-$AAF8)/$08+$20).
L $AAF8,$08,$2B,$02
N $AC50 The digits #N$00 to #N$09.
@ $AC50 label=Graphics_Control_Panel_Digits
  $AC50,$08 #UDG(#PC) Character #N((#PC-$AAF8)/$08+$20).
L $AC50,$08,$0A,$02
N $ACA0 The rest of the control panel.
  $ACA0,$08 #UDG(#PC) Character #N((#PC-$AAF8)/$08+$20).
L $ACA0,$08,$0C,$02

u $AD00
  $AD00,$3F

c $AD3F Start Game
@ $AD3F label=Start_Game
D $AD3F The main program, which #R$E69B calls once everything has loaded.
. Draws the control panel, then starts a new game.
  $AD3F,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $AD44,$03 Clear the screen using #SKOOLKID$0D6B(CLS).
  $AD47,$05 Open channel #N$02 (the upper screen) again.
  $AD4C,$06 Write *#R$EDE7 to *#R$EDE9.
  $AD52,$09 Call #R$C0AA.
  $AD5B,$03 Jump to #R$AFD9.

c $AD5E Main Loop
@ $AD5E label=Main_Loop
D $AD5E The main loop, run once for every step the helicopter takes.
N $AD5E Call the three handlers for the current room, set up by #R$B6E7.
  $AD5E,$09 Call the routine whose address is held at *#R$EC8C.
  $AD67,$09 Call the routine whose address is held at *#R$EC94.
  $AD70,$09 Call the routine whose address is held at *#R$ECA4.
  $AD79,$13 Jump to #R$AD8F if *#R$E809 is not equal to #N$0E.
  $AD8C,$03 Call #R$B8C4.
N $AD8F Room #N$0E is the only one where the scientist can be picked up, so
. the other rooms skip straight to here.
N $AD8F Now check for room #N($01), where the helicopter can land at the base.
@ $AD8F label=Main_Loop_Test_Base
  $AD8F,$13 Jump to #R$ADA5 if *#R$E809 is not equal to #N$01.
  $ADA2,$03 Jump to #R$B91E.
N $ADA5 Move the helicopter and the missiles, and note where the helicopter
. is now.
@ $ADA5 label=Main_Loop_Move
  $ADA5,$09 Call #R$DFA9.
  $ADAE,$0B Set PAPER to #INK$00.
  $ADB9,$09 Call #R$DA13.
  $ADC2,$0D Write *#R$9211 to *#R$E7A4.
  $ADCF,$0D Write *#R$9212 to *#R$E7D5.
  $ADDC,$13 Jump to #R$ADF2 unless *#R$E7F4 shows that a missile has hit
. something.
  $ADEF,$03 Call #R$B4E8.
N $ADF2 See #POKE(immunity,Immunity).
@ $ADF2 label=Main_Loop_Test_Crash
  $ADF2,$13 Jump to #R$AE08 unless *#R$E7A5 shows that the helicopter has
. crashed.
  $AE05,$03 Jump to #R$B386.
N $AE08 Play the sound of the engine. Its length is set by the frame of the
. rotor, so it buzzes on one frame and only clicks on the other.
N $AE08 #HTML(#AUDIO0(engine.wav)(#INCLUDE(Engine)))
@ $AE08 label=Main_Loop_Engine
  $AE08,$1A Sound the speaker for *#R$E7FC multiplied by #N$14 cycles with a
. pitch delay of #N$05.
N $AE22 Every third time round the loop, count down the bonus.
  $AE22,$1A Decrease *#R$FFFE by one.
  $AE3C,$13 Jump to #R$AE52 if *#R$FFFE is less than or equal to #N$00.
  $AE4F,$03 Jump to #R$AF03.
N $AE52 The counter has run out, so start it again and take one off the bonus.
@ $AE52 label=Main_Loop_Bonus
  $AE52,$0A Write #N$03 to *#R$FFFE.
N $AE5C See #POKE(infinite_bonus,Infinite Bonus).
  $AE5C,$29 Fetch the bonus from *#SKOOLKID$5C38(RASP) and
. *#SKOOLKID$5C39(PIP), less one, into *#R$ED2C.
  $AE85,$10 Jump to #R$AEA2 unless the bonus in *#R$ED2C has run out.
  $AE95,$0A Write #N$01 to *#R$E7E7, so this is the last life.
  $AE9F,$03 Jump to #R$B386.
N $AEA2 Store the bonus and print it.
@ $AEA2 label=Main_Loop_Store_Bonus
  $AEA2,$27 Write the low byte of the bonus in *#R$ED2C to
. *#SKOOLKID$5C38(RASP).
  $AEC9,$14 Write the high byte of the bonus in *#R$ED2C to
. *#SKOOLKID$5C39(PIP).
  $AEDD,$0B Set INK to #INK$04.
  $AEE8,$06 Write #N($000F,$04,$04) to *#R$ED2C.
  $AEEE,$06 Write #N($0014,$04,$04) to *#R$ED34.
  $AEF4,$06 Write #N($0000,$04,$04) to *#R$EC2C.
  $AEFA,$09 Call #R$9251.
N $AF03 Check the keys.
@ $AF03 label=Main_Loop_Keys
  $AF03,$10 Jump to #R$AF16 unless "0" is being pressed.
  $AF13,$03 Jump to #R$AFD9 to start a new game.
N $AF16 The game isn't being restarted, so check whether it is being paused.
@ $AF16 label=Main_Loop_Pause
  $AF16,$09 Call #R$A8AA.
N $AF1F Move to the next room if the helicopter has gone off any edge of the
. screen.
  $AF1F,$13 Jump to #R$AF3B if *#R$E7A4 is greater than or equal to #N$0A.
  $AF32,$06 Write #N($0001,$04,$04) to *#R$EC2C.
  $AF38,$03 Jump to #R$B5D3.
N $AF3B The helicopter hasn't gone off the left edge, so check the right.
@ $AF3B label=Main_Loop_Test_Right
  $AF3B,$13 Jump to #R$AF5A if *#R$E7A4 is less than or equal to #N$D3.
  $AF4E,$09 Write minus #N$01 to *#R$EC2C.
  $AF57,$03 Jump to #R$B5D3.
N $AF5A It hasn't gone off the right edge either, so check the top.
@ $AF5A label=Main_Loop_Test_Top
  $AF5A,$13 Jump to #R$AF79 if *#R$E7D5 is less than or equal to #N$AD.
  $AF6D,$09 Write minus #N$04 to *#R$EC2C.
  $AF76,$03 Jump to #R$B5D3.
N $AF79 It hasn't gone off the top, so check the bottom.
@ $AF79 label=Main_Loop_Test_Bottom
  $AF79,$13 Jump to #R$AF95 if *#R$E7D5 is greater than or equal to #N$40.
  $AF8C,$06 Write #N($0004,$04,$04) to *#R$EC2C.
  $AF92,$03 Jump to #R$B5D3.
N $AF95 Wait, for less time the more scientists have been rescued.
@ $AF95 label=Main_Loop_Delay
  $AF95,$06 Write #N($0001,$04,$04) to *#R$EC14.
@ $AF9B label=Main_Loop_Delay_Loop
  $AF9B,$0E Increment *#R$EC14.
  $AFA9,$2A Jump to #R$AFD6 if *#R$EC14 is greater than or equal to
. #N($0032,$04,$04) minus (*#R$FFF9 multiplied by #N($000A,$04,$04)).
  $AFD3,$03 Jump to #R$AF9B.
N $AFD6 The delay has finished, so go round again.
@ $AFD6 label=Main_Loop_Next
  $AFD6,$03 Jump to #R$AD5E.

c $AFD9 New Game
@ $AFD9 label=New_Game
D $AFD9 Resets everything for a new game, then shows the title page until a
. key is pressed.
  $AFD9,$0A Write #N$01 to *#R$FFF9.
  $AFE3,$0A Write #N$02 to *#R$FFFE.
  $AFED,$0A Write #N$00 to *#R$FFFF.
  $AFF7,$0A Write #N$02 to *#R$9245.
  $B001,$0A Write #N$02 to *#SKOOLKID$5C09(REPDEL).
  $B00B,$09 Call #R$A8EC.
  $B014,$0B Set BRIGHT to OFF.
  $B01F,$0A Write #N$01 to *#R$E809.
  $B029,$09 Call #R$5DC0.
N $B032 Set the bonus to #N$0C80 and the score to #N($0000,$04,$04).
  $B032,$0A Write #N$80 to *#SKOOLKID$5C38(RASP).
  $B03C,$0A Write #N$0C to *#SKOOLKID$5C39(PIP).
  $B046,$0A Write #N$00 to *#SKOOLKID$5C80(PR_CC).
  $B050,$0A Write #N$00 to *#SKOOLKID$5C80(PR_CC)+#N$01.
N $B05A Put back the tiles in rooms #N$0C and #N$10 which change during a
. game.
  $B05A,$0A Write #N$3A to *#R$8227(#N$851C).
  $B064,$0A Write #N$4D to *#R$851B.
  $B06E,$06 Write #R$84C1 to *#R$ED2C.
N $B074 This loop puts back one entry of the room data at a time, as both an
. attribute and a tile.
@ $B074 label=New_Game_Tiles
  $B074,$0A Write #N$4D to the address held in *#R$ED2C.
  $B07E,$12 Write #N$38 to *(*#R$ED2C plus #N$01).
  $B090,$0E Increase *#R$ED2C by #N($0003,$04,$04).
  $B09E,$10 Jump to #R$B0B1 if *#R$ED2C is greater than or equal to
. #R$8227(#N$84D7).
  $B0AE,$03 Jump to #R$B074.
N $B0B1 Set up the helicopter and the second sprite.
@ $B0B1 label=New_Game_Sprites
  $B0B1,$0A Write #N$00 to *#R$E813.
  $B0BB,$0A Write #N$06 to *#R$922F.
  $B0C5,$0A Write #N$07 to *#R$9230.
  $B0CF,$0A Write #N$01 to *#R$E812.
  $B0D9,$0A Write #N$04 to *#R$9209.
  $B0E3,$0A Write #N$10 to *#R$920A.
  $B0ED,$0A Write #N$02 to *#R$9222.
  $B0F7,$0A Write #N$08 to *#R$9223.
  $B101,$0A Write #N$78 to *#R$E810.
  $B10B,$0A Write #N$F5 to *#R$E810(#N$E811).
N $B115 Print the title page, using #R$E8D7.
  $B115,$0A Write #N$06 to *#R$E7F6.
  $B11F,$06 Write #R$FE9C to *#R$ED34.
  $B125,$06 Write #N($0000,$04,$04) to *#R$EC34.
  $B12B,$06 Write #N($000F,$04,$04) to *#R$EC2C.
  $B131,$09 Call #R$E8D7.
  $B13A,$06 Write #R$FEA0 to *#R$ED34.
  $B140,$06 Write #N($0002,$04,$04) to *#R$EC34.
  $B146,$06 Write #N($000A,$04,$04) to *#R$EC2C.
  $B14C,$09 Call #R$E8D7.
  $B155,$0A Write #N$07 to *#R$E7F6.
  $B15F,$0A Write #N$05 to *#R$E7F7.
  $B169,$0A Write #N$05 to *#R$E7F8.
  $B173,$06 Write #R$FEAE to *#R$ED34.
  $B179,$06 Write #N($0005,$04,$04) to *#R$EC34.
  $B17F,$06 Write #N($0001,$04,$04) to *#R$EC2C.
  $B185,$09 Call #R$E8D7.
  $B18E,$0A Write #N$06 to *#R$E7F6.
  $B198,$06 Write #R$FF0B to *#R$ED34.
  $B19E,$06 Write #N($0008,$04,$04) to *#R$EC34.
  $B1A4,$06 Write #N($0001,$04,$04) to *#R$EC2C.
  $B1AA,$09 Call #R$E8D7.
  $B1B3,$0A Write #N$07 to *#R$E7F6.
  $B1BD,$0A Write #N$06 to *#R$E7F7.
  $B1C7,$06 Write #R$FF2B to *#R$ED34.
  $B1CD,$06 Write #N($000C,$04,$04) to *#R$EC34.
  $B1D3,$06 Write #N($0009,$04,$04) to *#R$EC2C.
  $B1D9,$09 Call #R$E8D7.
  $B1E2,$06 Write #N($0002,$04,$04) to *#R$EC34.
  $B1E8,$09 Call #R$BB91.
  $B1F1,$06 Write #N($0004,$04,$04) to *#R$EC34.
  $B1F7,$09 Call #R$BB91.
N $B200 Wait for a key to be pressed.
@ $B200 label=New_Game_Wait
  $B200,$10 Jump to #R$B213 if the code of the key being pressed is non-zero.
  $B210,$03 Jump to #R$B200.
N $B213 Fade the title page away, then set up the first room.
@ $B213 label=New_Game_Start
  $B213,$09 Call #R$F53C.
  $B21C,$0A Write #N$01 to *#R$E86A.
  $B226,$0A Write #N$01 to *#R$E809.
  $B230,$0A Write #N$5A to *#R$E7F2.
  $B23A,$0A Write #N$46 to *#R$E7F3.
  $B244,$0A Write #N$05 to *#R$E7E7.
  $B24E,$09 Call #R$5DC0.
  $B257,$09 Call #R$A7F8.
E $AFD9 Continue on to #R$B260.

c $B260 Start Life
@ $B260 label=Start_Life
D $B260 Puts the helicopter back at its starting point in the current room
. and starts it off again.
  $B260,$0A Write #N$01 to *#R$91C3.
  $B26A,$0A Write #N$02 to *#R$9213.
  $B274,$0A Write #N$03 to *#R$922C.
  $B27E,$0D Write *#R$E7F2 to *#R$9211.
  $B28B,$0D Write *#R$E7F3 to *#R$9212.
  $B298,$09 Write *#R$E809 to *#R$EC54.
  $B2A1,$03 Call #R$B6E7.
N $B2A4 Print the score.
  $B2A4,$06 Write #N($0000,$04,$04) to *#R$EC2C.
  $B2AA,$06 Write #N($0014,$04,$04) to *#R$ED34.
  $B2B0,$06 Write #N($0001,$04,$04) to *#R$ED2C.
  $B2B6,$0B Set INK to #INK$04.
  $B2C1,$09 Call #R$9251.
  $B2CA,$0A Write #N$FF to *#R$E815.
  $B2D4,$0A Write #N$FF to *#R$E819.
  $B2DE,$0D Write *#R$E812 to *#R$E7FF.
  $B2EB,$0A Write #N$00 to *#R$E7FC.
  $B2F5,$0D Write *#R$E813 to *#R$E7FD.
  $B302,$0A Write #N$07 to *#R$E7F9.
  $B30C,$0A Write #N$03 to *#R$E7FA.
  $B316,$0A Write #N$01 to *#R$E7FB.
  $B320,$0D Write *#R$E810 to *#R$920D.
  $B32D,$0D Write *#R$E810(#N$E811) to *#R$920E.
N $B33A Print the number of lives left, using the digits at
. #R$AAF8(#N$AC50).
  $B33A,$0A Write #N$AB to *#SKOOLKID$5C36(CHARS)+#N$01.
  $B344,$0A Write #N$28 to *#SKOOLKID$5C36(CHARS).
  $B34E,$35 Print at row #N($14), column #N($0A), INK #INK($04), character
. *#R$E7E7 plus #N$25.
  $B383,$03 Jump to #R$AD5E.

c $B386 Lose Life
@ $B386 label=Lose_Life
D $B386 The helicopter has crashed.
  $B386,$0A Write #N$00 to *#R$E7A5.
N $B390 See #POKE(infinite_lives,Infinite Lives).
  $B390,$1A Decrease *#R$E7E7 by one.
  $B3AA,$09 Call #R$A730.
  $B3B3,$13 Jump to #R$B3C9 if *#R$E7E7 is non-zero.
  $B3C6,$03 Jump to #R$B3D5.
N $B3C9 There are lives left, so draw the room again and carry on.
@ $B3C9 label=Lose_Life_Restart
  $B3C9,$09 Call #R$5DC0.
  $B3D2,$03 Jump to #R$B260.

c $B3D5 Game Over
@ $B3D5 label=Game_Over
D $B3D5 Updates the high score, then shows it on an empty screen below the
. message at #R$FF49.
  $B3D5,$09 Call #R$A7AD.
  $B3DE,$0A Write #N$07 to *#R$E7F6.
  $B3E8,$0A Write #N$06 to *#R$E7F7.
  $B3F2,$06 Write #N($0002,$04,$04) to *#R$EC34.
  $B3F8,$06 Write #N($000C,$04,$04) to *#R$EC2C.
  $B3FE,$06 Write #R$FF49 to *#R$ED34.
  $B404,$09 Call #R$E8D7.
N $B40D Update the high score at #R$FFF7 if the score beats it.
  $B40D,$1E Write the word at #SKOOLKID$5C80(PR_CC) to *#R$ED94.
  $B42B,$1E Write the word at #R$FFF7 to *#R$ECB4.
  $B449,$0B Set INK to #INK$04.
  $B454,$06 Write #N($000D,$04,$04) to *#R$ED2C.
  $B45A,$06 Write #N($0005,$04,$04) to *#R$ED34.
  $B460,$10 Jump to #R$B476 if *#R$ED94 is less than or equal to *#R$ECB4.
  $B470,$06 Write *#R$ED94 to *#R$ECB4.
N $B476 *#R$ECB4 now holds the higher of the score and the old high score.
N $B476 Store it as the high score, then get ready to print it.
@ $B476 label=Game_Over_High_Score
  $B476,$29 Write *#R$ECB4 minus (#N$0100 multiplied by the high byte of
. *#R$ECB4) to *#SKOOLKID$5C38(RASP).
  $B49F,$14 Write the high byte of *#R$ECB4 to *#SKOOLKID$5C39(PIP).
  $B4B3,$0D Write *#SKOOLKID$5C38(RASP) to *#R$FFF7.
  $B4C0,$0D Write *#SKOOLKID$5C39(PIP) to *#R$FFF7(#N$FFF8).
  $B4CD,$06 Write #N($0000,$04,$04) to *#R$EC2C.
  $B4D3,$09 Call #R$9251.
  $B4DC,$09 Call #R$A88E.
  $B4E5,$03 Jump to #R$AFD9.

c $B4E8 Hit Target
@ $B4E8 label=Hit_Target
D $B4E8 A missile has hit the target in the current room.
  $B4E8,$0A Write #N$00 to *#R$E7F4.
  $B4F2,$13 Jump to #R$B528 if *#R$E809 is not equal to #N$06.
  $B505,$0A Write #N$0A to *#R$E7B8.
  $B50F,$0A Write #N$04 to *#R$E7B9.
  $B519,$06 Write #N($0001,$04,$04) to *#R$EC34.
  $B51F,$09 Call #R$BB91.
N $B528 Room #N$0B.
@ $B528 label=Hit_Target_Room_Eleven
  $B528,$13 Jump to #R$B559 if *#R$E809 is not equal to #N$0B.
  $B53B,$0A Write #N$15 to *#R$E7B8.
  $B545,$0A Write #N$02 to *#R$E7B9.
  $B54F,$0A Write #N$12 to *#SKOOLKID$5C09(REPDEL).
N $B559 Room #N$10.
@ $B559 label=Hit_Target_Room_Sixteen
  $B559,$13 Jump to #R$B58F if *#R$E809 is not equal to #N$10.
  $B56C,$0A Write #N$13 to *#R$E7B8.
  $B576,$0A Write #N$0D to *#R$E7B9.
  $B580,$06 Write #N($0003,$04,$04) to *#R$EC34.
  $B586,$09 Call #R$BB91.
N $B58F Nothing else happens in room #N$0E.
@ $B58F label=Hit_Target_Room_Fourteen
  $B58F,$13 Jump to #R$B5A3 if *#R$E809 is not equal to #N$0E.
  $B5A2,$01 Return.
N $B5A3 Anywhere else, remove the target and score #N$4B points.
@ $B5A3 label=Hit_Target_Score
  $B5A3,$09 Call #R$D59F.
  $B5AC,$06 Write #N($004B,$04,$04) to *#R$EC2C.
  $B5B2,$0B Set INK to #INK$04.
  $B5BD,$06 Write #N($0014,$04,$04) to *#R$ED34.
  $B5C3,$06 Write #N($0001,$04,$04) to *#R$ED2C.
  $B5C9,$09 Call #R$9251.
  $B5D2,$01 Return.

c $B5D3 Change Room
@ $B5D3 label=Change_Room
D $B5D3 The helicopter has gone off the edge of the screen, so moves it into
. the next room and scrolls that room on to the screen.
R $B5D3 EC2C Room number offset (#N$01 left, minus #N$01 right, #N$04 down, minus #N$04 up)
  $B5D3,$0D Write *#R$9211 to *#R$E7F2.
  $B5E0,$0D Write *#R$9212 to *#R$E7F3.
  $B5ED,$17 Increase *#R$E809 by *#R$EC2C.
  $B604,$0D Write *#R$E809 to *#R$E86A.
  $B611,$0D Write *#R$E7FD to *#R$E813.
  $B61E,$0D Write *#R$920D to *#R$E810.
  $B62B,$0D Write *#R$920E to *#R$E810(#N$E811).
  $B638,$0D Write *#R$E7FF to *#R$E812.
N $B645 Put the helicopter at the opposite edge of the screen, and set the
. direction to scroll.
  $B645,$10 Jump to #R$B669 if *#R$EC2C is not equal to #N($0001,$04,$04).
  $B655,$0A Write #N$D2 to *#R$E7F2.
  $B65F,$0A Write #N$04 to *#R$E808.
N $B669 The helicopter didn't leave to the left.
N $B669 Check whether it left to the right. If so, it comes in at the left
. edge of the next room.
@ $B669 label=Change_Room_Right
  $B669,$13 Jump to #R$B690 if *#R$EC2C is not equal to minus #N$01.
  $B67C,$0A Write #N$0A to *#R$E7F2.
  $B686,$0A Write #N$03 to *#R$E808.
N $B690 The helicopter didn't leave to the right.
N $B690 Check whether it left at the bottom. If so, it comes in at the top of
. the next room.
@ $B690 label=Change_Room_Down
  $B690,$10 Jump to #R$B6B4 if *#R$EC2C is not equal to #N($0004,$04,$04).
  $B6A0,$0A Write #N$AA to *#R$E7F3.
  $B6AA,$0A Write #N$01 to *#R$E808.
N $B6B4 The helicopter didn't leave at the bottom.
N $B6B4 Check whether it left at the top. If so, it comes in at the bottom of
. the next room.
@ $B6B4 label=Change_Room_Up
  $B6B4,$13 Jump to #R$B6DB if *#R$EC2C is not equal to minus #N$04.
  $B6C7,$0A Write #N$44 to *#R$E7F3.
  $B6D1,$0A Write #N$02 to *#R$E808.
N $B6DB All four directions have been checked, so the start position and the
. scroll direction are set.
N $B6DB Scroll the new room on to the screen, then carry on playing in it.
@ $B6DB label=Change_Room_Scroll
  $B6DB,$09 Call #R$5DC9.
  $B6E4,$03 Jump to #R$B260.

c $B6E7 Set Room Handlers
@ $B6E7 label=Set_Room_Handlers
D $B6E7 Sets the routines which #R$AD5E calls every time round the loop
. while the helicopter is in a room. Most rooms have none, so all of them
. point at #R$E7E6, which just returns.
R $B6E7 EC54 Room number
  $B6E7,$0A Write #N$00 to *#R$E7E4.
  $B6F1,$06 Write #R$E7E6 to *#R$EC94.
  $B6F7,$06 Write #R$E7E6 to *#R$EC8C.
  $B6FD,$06 Write #R$E7E6 to *#R$ECA4.
  $B703,$06 Write #R$E7E6 to *#R$ECAC.
  $B709,$10 Jump to #R$B71C if *#R$EC54 is not equal to #N($0002,$04,$04).
  $B719,$03 Jump to #R$B7B5.
N $B71C It isn't room #N($02), so check for room #N$03.
@ $B71C label=Set_Room_Handlers_Test_Room_Three
  $B71C,$10 Jump to #R$B72F if *#R$EC54 is not equal to #N($0003,$04,$04).
  $B72C,$03 Jump to #R$B7D0.
N $B72F It isn't room #N($03), so check for room #N$07.
@ $B72F label=Set_Room_Handlers_Test_Room_Seven
  $B72F,$10 Jump to #R$B742 if *#R$EC54 is not equal to #N($0007,$04,$04).
  $B73F,$03 Jump to #R$B7EB.
N $B742 It isn't room #N($07), so check for room #N$08.
@ $B742 label=Set_Room_Handlers_Test_Room_Eight
  $B742,$10 Jump to #R$B755 if *#R$EC54 is not equal to #N($0008,$04,$04).
  $B752,$03 Jump to #R$B800.
N $B755 It isn't room #N($08), so check for room #N$0A.
@ $B755 label=Set_Room_Handlers_Test_Room_Ten
  $B755,$10 Jump to #R$B768 if *#R$EC54 is not equal to #N($000A,$04,$04).
  $B765,$03 Jump to #R$B80F.
N $B768 It isn't room #N($0A), so check for room #N$0B.
@ $B768 label=Set_Room_Handlers_Test_Room_Eleven
  $B768,$10 Jump to #R$B77B if *#R$EC54 is not equal to #N($000B,$04,$04).
  $B778,$03 Jump to #R$B81E.
N $B77B It isn't room #N($0B), so check for room #N$0C.
@ $B77B label=Set_Room_Handlers_Test_Room_Twelve
  $B77B,$10 Jump to #R$B78E if *#R$EC54 is not equal to #N($000C,$04,$04).
  $B78B,$03 Jump to #R$B82D.
N $B78E It isn't room #N($0C), so check for room #N$0E.
@ $B78E label=Set_Room_Handlers_Test_Room_Fourteen
  $B78E,$10 Jump to #R$B7A1 if *#R$EC54 is not equal to #N($000E,$04,$04).
  $B79E,$03 Jump to #R$B83C.
N $B7A1 It isn't room #N($0E), so check for room #N$10.
@ $B7A1 label=Set_Room_Handlers_Test_Room_Sixteen
  $B7A1,$10 Jump to #R$B7B4 if *#R$EC54 is not equal to #N($0010,$04,$04).
  $B7B1,$03 Jump to #R$B869.
N $B7B4 Either the handlers have been set up, or the room doesn't have any.
@ $B7B4 label=Set_Room_Handlers_Return
  $B7B4,$01 Return.
N $B7B5 Room #N$02.
@ $B7B5 label=Set_Room_Handlers_Room_Two
  $B7B5,$06 Write #R$A942 to *#R$EC94.
  $B7BB,$0A Write #N$02 to *#R$FFFD.
  $B7C5,$0A Write #N$0A to *#R$FFFC.
  $B7CF,$01 Return.
N $B7D0 Room #N$03.
@ $B7D0 label=Set_Room_Handlers_Room_Three
  $B7D0,$06 Write #R$A98A to *#R$EC94.
  $B7D6,$0A Write #N$03 to *#R$FFFB.
  $B7E0,$0A Write #N$00 to *#R$FFFA.
  $B7EA,$01 Return.
N $B7EB Room #N$07.
@ $B7EB label=Set_Room_Handlers_Room_Seven
  $B7EB,$06 Write #R$D17B to *#R$EC94.
  $B7F1,$06 Write #R$CF8C to *#R$EC8C.
  $B7F7,$06 Write #R$D905 to *#R$ECA4.
  $B7FD,$03 Jump to #R$B8B8.
N $B800 Room #N$08.
@ $B800 label=Set_Room_Handlers_Room_Eight
  $B800,$06 Write #R$D6A3 to *#R$EC94.
  $B806,$06 Write #R$D7CF to *#R$EC8C.
  $B80C,$03 Jump to #R$B8B8.
N $B80F Room #N$0A.
@ $B80F label=Set_Room_Handlers_Room_Ten
  $B80F,$06 Write #R$C1E5 to *#R$EC94.
  $B815,$06 Write #R$D7CF to *#R$EC8C.
  $B81B,$03 Jump to #R$B8B8.
N $B81E Room #N$0B.
@ $B81E label=Set_Room_Handlers_Room_Eleven
  $B81E,$06 Write #R$C6F9 to *#R$EC94.
  $B824,$06 Write #R$D6A3 to *#R$EC8C.
  $B82A,$03 Jump to #R$B8B8.
N $B82D Room #N$0C.
@ $B82D label=Set_Room_Handlers_Room_Twelve
  $B82D,$06 Write #R$C6F9 to *#R$EC94.
  $B833,$06 Write #R$D7CF to *#R$EC8C.
  $B839,$03 Jump to #R$B8B8.
N $B83C Room #N($0E), which also has a third sprite.
@ $B83C label=Set_Room_Handlers_Room_Fourteen
  $B83C,$0A Write #N$03 to *#R$91C3.
  $B846,$0A Write #N$42 to *#R$E80E.
  $B850,$0A Write #N$64 to *#R$E80F.
  $B85A,$06 Write #R$8B03 to *#R$EC94.
  $B860,$06 Write #R$D7CF to *#R$EC8C.
  $B866,$03 Jump to #R$B8B8.
N $B869 Room #N($10), which also blanks out tiles in room #N$0C.
@ $B869 label=Set_Room_Handlers_Room_Sixteen
  $B869,$06 Write #R$84C1 to *#R$ED2C.
N $B86F This loop blanks out one entry of the room data at a time, as both an
. attribute and a tile.
@ $B86F label=Set_Room_Handlers_Tiles
  $B86F,$0A Write #N$07 to the address held in *#R$ED2C.
  $B879,$12 Write #N$20 to *(*#R$ED2C plus #N$01).
  $B88B,$0E Increase *#R$ED2C by #N($0003,$04,$04).
  $B899,$10 Jump to #R$B8AC if *#R$ED2C is greater than or equal to
. #R$8227(#N$84D7).
  $B8A9,$03 Jump to #R$B86F.
N $B8AC The tiles have all been blanked out, so set the handlers for room
. #N$10.
@ $B8AC label=Set_Room_Handlers_Room_Sixteen_Store
  $B8AC,$06 Write #R$CCB7 to *#R$EC94.
  $B8B2,$06 Write #R$D905 to *#R$EC8C.
N $B8B8 Set up the rest of the room.
@ $B8B8 label=Set_Room_Handlers_Setup
  $B8B8,$09 Call #R$D368.
  $B8C1,$03 Jump to #R$B7B4.

c $B8C4 Pick Up Scientist
@ $B8C4 label=Pick_Up_Scientist
D $B8C4 Called every time round the loop while the helicopter is in room
. #N$0E. Once it has flown far enough to the left, the scientist (the third
. sprite) is removed and *#R$FFFF is set to show that the helicopter is
. carrying them.
  $B8C4,$13 Jump to #R$B8E2 if *#R$FFFF is not equal to #N$01.
  $B8D7,$0A Write #N$02 to *#R$91C3.
  $B8E1,$01 Return.
N $B8E2 The scientist hasn't been picked up yet, so check whether the
. helicopter has reached them.
@ $B8E2 label=Pick_Up_Scientist_Test
  $B8E2,$13 Jump to #R$B8F6 if *#R$9211 is less than or equal to #N$29.
  $B8F5,$01 Return.
N $B8F6 The helicopter has reached the scientist, so pick them up.
@ $B8F6 label=Pick_Up_Scientist_Remove
  $B8F6,$0A Write #N$03 to *#R$9245.
  $B900,$09 Call #R$8CA0.
  $B909,$0A Write #N$02 to *#R$91C3.
  $B913,$0A Write #N$01 to *#R$FFFF.
  $B91D,$01 Return.

c $B91E Land At Base
@ $B91E label=Land_At_Base
D $B91E Called every time round the loop while the helicopter is in room
. #N$01. If it has landed while carrying a scientist, the bonus is added to
. the score and the next scientist is waiting.
  $B91E,$13 Jump to #R$B934 if *#R$FFFF is not equal to #N$01.
  $B931,$03 Jump to #R$B937.
N $B934 There is no scientist on board, so there is nothing to do here.
@ $B934 label=Land_At_Base_Not_Carrying
  $B934,$03 Jump to #R$ADA5.
N $B937 There is a scientist on board, so check whether the helicopter has
. landed.
@ $B937 label=Land_At_Base_Test
  $B937,$13 Jump to #R$B94D if *#R$9212 is less than or equal to #N$46.
  $B94A,$03 Jump to #R$ADA5.
N $B94D Add the bonus to the score, then add #N$03E8 to the bonus.
@ $B94D label=Land_At_Base_Score
  $B94D,$1E Write the word at #SKOOLKID$5C38(RASP) to *#R$ED2C.
  $B96B,$1E Write the word at #SKOOLKID$5C80(PR_CC) to *#R$ED34.
  $B989,$0E Increase *#R$ED34 by *#R$ED2C.
  $B997,$27 Write *#R$ED34 minus (#N$0100 multiplied by the high byte of
. *#R$ED34) to *#SKOOLKID$5C80(PR_CC).
  $B9BE,$14 Write the high byte of *#R$ED34 to *#SKOOLKID$5C80(PR_CC)+#N$01.
  $B9D2,$0E Increase *#R$ED2C by #N$03E8.
  $B9E0,$14 Write the high byte of *#R$ED2C to *#SKOOLKID$5C39(PIP).
N $B9F4 Play a falling tone.
N $B9F4 #HTML(#AUDIO0(rescue.wav)(#INCLUDE(Rescue)))
  $B9F4,$06 Write #N($0001,$04,$04) to *#R$ED14.
N $B9FA This loop plays one short note at a time, with each one lower than the
. last.
@ $B9FA label=Land_At_Base_Tone
  $B9FA,$0B Sound the speaker for #N$32 cycles with a pitch delay of *#R$ED14.
  $BA05,$0E Increment *#R$ED14.
  $BA13,$10 Jump to #R$BA26 if *#R$ED14 is greater than or equal to
. #N($0064,$04,$04).
  $BA23,$03 Jump to #R$B9FA.
N $BA26 Put back the tiles which change during a game.
@ $BA26 label=Land_At_Base_Tiles
  $BA26,$09 Call #R$A8EC.
  $BA2F,$06 Write #R$84C1 to *#R$ED2C.
@ $BA35 label=Land_At_Base_Tiles_Loop
  $BA35,$0A Write #N$4D to the address held in *#R$ED2C.
  $BA3F,$12 Write #N$38 to *(*#R$ED2C plus #N$01).
  $BA51,$0E Increase *#R$ED2C by #N($0003,$04,$04).
  $BA5F,$10 Jump to #R$BA72 if *#R$ED2C is greater than or equal to
. #R$8227(#N$84D7).
  $BA6F,$03 Jump to #R$BA35.
N $BA72 The tiles are finished, so put back the walls in rooms #N$07 and
. #N$0B.
@ $BA72 label=Land_At_Base_Walls
  $BA72,$06 Write #N($0002,$04,$04) to *#R$EC34.
  $BA78,$09 Call #R$BB91.
  $BA81,$06 Write #N($0004,$04,$04) to *#R$EC34.
  $BA87,$09 Call #R$BB91.
  $BA90,$0A Write #N$3A to *#R$8227(#N$851C).
  $BA9A,$0A Write #N$4D to *#R$851B.
N $BAA4 Count the rescue, and finish the game after the fifth.
  $BAA4,$17 Increment *#R$FFF9.
  $BABB,$13 Jump to #R$BAD1 if *#R$FFF9 is not equal to #N$06.
  $BACE,$03 Jump to #R$BB24.
N $BAD1 Award an extra life and reset everything for the next scientist.
@ $BAD1 label=Land_At_Base_Next
  $BAD1,$17 Increment *#R$E7E7.
  $BAE8,$0A Write #N$00 to *#R$FFFF.
  $BAF2,$0A Write #N$02 to *#R$9245.
  $BAFC,$0A Write #N$02 to *#SKOOLKID$5C09(REPDEL).
  $BB06,$06 Write #N($0000,$04,$04) to *#R$EC2C.
  $BB0C,$06 Write #N($0001,$04,$04) to *#R$ED2C.
  $BB12,$06 Write #N($0014,$04,$04) to *#R$ED34.
  $BB18,$09 Call #R$9251.
  $BB21,$03 Jump to #R$ADA5.

c $BB24 Complete Game
@ $BB24 label=Complete_Game
D $BB24 All five scientists have been rescued.
  $BB24,$0A Write #N$07 to *#R$E7F6.
  $BB2E,$0A Write #N$05 to *#R$E7F7.
  $BB38,$06 Write #R$FF65 to *#R$ED34.
  $BB3E,$06 Write #N($0005,$04,$04) to *#R$EC34.
  $BB44,$06 Write #N($0008,$04,$04) to *#R$EC2C.
  $BB4A,$09 Call #R$E8D7.
  $BB53,$06 Write #R$FF85 to *#R$ED34.
  $BB59,$06 Write #N($000A,$04,$04) to *#R$EC34.
  $BB5F,$06 Write #N($000D,$04,$04) to *#R$EC2C.
  $BB65,$09 Call #R$E8D7.
  $BB6E,$09 Call #R$A88E.
  $BB77,$03 Jump to #R$AFD9.

u $BB7A
  $BB7A,$17

c $BB91 Change Room Walls
@ $BB91 label=Change_Room_Walls
D $BB91 Changes the tiles in the room data for rooms #N$07 and #N$0B.
. #TABLE(default,centre,centre)
. { =h *#R$EC34 | =h Change }
. { #N$01 | Remove the walls in room #N$07 }
. { #N$02 | Put back the walls in room #N$07 }
. { #N$03 | Remove the walls in room #N$0B }
. { #N$04 | Put back the walls in room #N$0B }
. TABLE#
R $BB91 EC34 Which change to make
N $BB91 These are the last two bytes of a call to #SKOOLKID$0D6B(CLS), which
. this entry point skips.
  $BB91,$02 These instructions do nothing useful here.
  $BB93,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $BB98,$06 Copy *#R$EDE7 to *#R$EDE9.
  $BB9E,$10 Jump to #R$BBB1 if *#R$EC34 is less than or equal to
. #N($0002,$04,$04).
  $BBAE,$03 Jump to #R$BCBC.
N $BBB1 This is a change to room #N($07), so find out which one.
@ $BBB1 label=Change_Room_Walls_Seven_Test
  $BBB1,$10 Jump to #R$BBC4 if *#R$EC34 is not equal to #N($0002,$04,$04).
  $BBC1,$03 Jump to #R$BC13.
N $BBC4 Remove the walls in room #N$07.
@ $BBC4 label=Change_Room_Walls_Seven_Remove
  $BBC4,$0A Write #N$00 to *#R$74C2.
  $BBCE,$0A Write #N$00 to *#R$74C5.
  $BBD8,$0A Write #N$02 to *#R$74C8.
  $BBE2,$0A Write #N$02 to *#R$74CB.
  $BBEC,$06 Write #R$74E0 to *#R$EC2C.
  $BBF2,$03 Call #R$BE18.
  $BBF5,$06 Write #R$74EC to *#R$EC2C.
  $BBFB,$03 Call #R$BE18.
  $BBFE,$06 Write #R$750A to *#R$EC2C.
  $BC04,$03 Call #R$BE18.
  $BC07,$06 Write #R$74FB to *#R$EC2C.
  $BC0D,$03 Call #R$BE18.
  $BC10,$03 Jump to #R$BD2C.
N $BC13 Put back the walls in room #N$07.
@ $BC13 label=Change_Room_Walls_Seven
  $BC13,$06 Write #R$74E0 to *#R$EC2C.
  $BC19,$03 Call #R$BE7E.
  $BC1C,$06 Write #R$74EC to *#R$EC2C.
  $BC22,$03 Call #R$BE7E.
  $BC25,$06 Write #R$750A to *#R$EC2C.
  $BC2B,$03 Call #R$BE7E.
  $BC2E,$06 Write #R$74FB to *#R$EC2C.
  $BC34,$03 Call #R$BE7E.
  $BC37,$0A Write #N$30 to *#R$7513.
  $BC41,$0A Write #N$7B to *#R$7435(#N$7514).
  $BC4B,$0A Write #N$3D to *#R$7435(#N$7511).
  $BC55,$0A Write #N$37 to *#R$7510.
  $BC5F,$0A Write #N$37 to *#R$7504.
  $BC69,$0A Write #N$3D to *#R$7435(#N$7505).
  $BC73,$0A Write #N$DB to *#R$7435(#N$74F3).
  $BC7D,$0A Write #N$07 to *#R$74E9.
  $BC87,$0A Write #N$20 to *#R$7435(#N$74EA).
  $BC91,$0A Write #N$04 to *#R$74C2.
  $BC9B,$0A Write #N$38 to *#R$74C5.
  $BCA5,$0A Write #N$3A to *#R$74C8.
  $BCAF,$0A Write #N$3A to *#R$74CB.
  $BCB9,$03 Jump to #R$BD2C.
N $BCBC Change the walls in room #N$0B.
@ $BCBC label=Change_Room_Walls_Eleven
  $BCBC,$10 Jump to #R$BCCF if *#R$EC34 is not equal to #N($0004,$04,$04).
  $BCCC,$03 Jump to #R$BCFF.
N $BCCF Remove the walls in room #N$0B.
@ $BCCF label=Change_Room_Walls_Eleven_Remove
  $BCCF,$06 Write #R$7F39 to *#R$EC2C.
  $BCD5,$03 Call #R$BD2D.
  $BCD8,$06 Write #R$7F54 to *#R$EC2C.
  $BCDE,$03 Call #R$BD2D.
  $BCE1,$06 Write #R$7F6F to *#R$EC2C.
  $BCE7,$03 Call #R$BD2D.
  $BCEA,$06 Write #R$7F90 to *#R$EC2C.
  $BCF0,$03 Call #R$BD2D.
  $BCF3,$06 Write #R$7FB7 to *#R$EC2C.
  $BCF9,$03 Call #R$BD2D.
  $BCFC,$03 Jump to #R$BD2C.
N $BCFF Put back the walls in room #N$0B.
@ $BCFF label=Change_Room_Walls_Eleven_Restore
  $BCFF,$06 Write #R$7F39 to *#R$EC2C.
  $BD05,$03 Call #R$BD93.
  $BD08,$06 Write #R$7F54 to *#R$EC2C.
  $BD0E,$03 Call #R$BD93.
  $BD11,$06 Write #R$7F6F to *#R$EC2C.
  $BD17,$03 Call #R$BD93.
  $BD1A,$06 Write #R$7F90 to *#R$EC2C.
  $BD20,$03 Call #R$BD93.
  $BD23,$06 Write #R$7FB7 to *#R$EC2C.
  $BD29,$03 Call #R$BD93.
@ $BD2C label=Change_Room_Walls_Return
  $BD2C,$01 Return.

c $BD2D Blank Room Wall
@ $BD2D label=Blank_Room_Wall
D $BD2D Writes #COLOUR$07 spaces to eight tiles in the room data.
R $BD2D EC2C Address of the first tile
  $BD2D,$2A Loop *#R$EC3C from *#R$EC2C to *#R$EC2C plus #N($0015,$04,$04) in
. steps of #N($0003,$04,$04).
  $BD57,$0A Write #N$07 to the address held in *#R$EC3C.
  $BD61,$12 Write #N$20 to *(*#R$EC3C plus #N$01).
  $BD73,$1F Move *#R$EC3C on by its step and loop back while it hasn't passed
. its limit.
@ $BD89 label=Blank_Room_Wall_Test_Limit
  $BD92,$01 Return.

c $BD93 Restore Room Wall
@ $BD93 label=Restore_Room_Wall
D $BD93 Writes eight tiles of character #N$21 to the room data, coloured
. from the table at #R$E7F9.
R $BD93 EC2C Address of the first tile
  $BD93,$06 Write #N($0000,$04,$04) to *#R$EC44.
  $BD99,$2A Loop *#R$EC3C from *#R$EC2C to *#R$EC2C plus #N($0015,$04,$04) in
. steps of #N($0003,$04,$04).
  $BDC3,$15 Write *(#R$E7F9 plus *#R$EC44) to the address held in *#R$EC3C.
  $BDD8,$0E Increment *#R$EC44.
  $BDE6,$12 Write #N$21 to *(*#R$EC3C plus #N$01).
  $BDF8,$1F Move *#R$EC3C on by its step and loop back while it hasn't passed
. its limit.
@ $BE0E label=Restore_Room_Wall_Test_Limit
  $BE17,$01 Return.

c $BE18 Blank Room Wall Short
@ $BE18 label=Blank_Room_Wall_Short
D $BE18 Writes #COLOUR$07 spaces to four tiles in the room data.
R $BE18 EC2C Address of the first tile
  $BE18,$2A Loop *#R$EC3C from *#R$EC2C to *#R$EC2C plus #N($0009,$04,$04) in
. steps of #N($0003,$04,$04).
  $BE42,$0A Write #N$07 to the address held in *#R$EC3C.
  $BE4C,$12 Write #N$20 to *(*#R$EC3C plus #N$01).
  $BE5E,$1F Move *#R$EC3C on by its step and loop back while it hasn't passed
. its limit.
@ $BE74 label=Blank_Room_Wall_Short_Test_Limit
  $BE7D,$01 Return.

c $BE7E Restore Room Wall Short
@ $BE7E label=Restore_Room_Wall_Short
D $BE7E Writes four tiles back to the room data.
R $BE7E EC2C Address of the first tile
  $BE7E,$0A Write #N$04 to the address held in *#R$EC2C.
  $BE88,$12 Write #N$46 to *(*#R$EC2C plus #N$01).
  $BE9A,$12 Write #N$38 to *(*#R$EC2C plus #N$03).
  $BEAC,$12 Write #N$3C to *(*#R$EC2C plus #N$04).
  $BEBE,$12 Write #N$38 to *(*#R$EC2C plus #N$06).
  $BED0,$12 Write #N$DA to *(*#R$EC2C plus #N$07).
  $BEE2,$12 Write #N$38 to *(*#R$EC2C plus #N$09).
  $BEF4,$12 Write #N$DA to *(*#R$EC2C plus #N$0A).
  $BF06,$01 Return.

u $BF07
  $BF07,$19

b $BF20 Graphics: Explosion
@ $BF20 label=Graphics_Explosion
D $BF20 Four frames, each four bytes wide and #N$10 pixel lines high, which
. #R$A730 shows in place of the helicopter when it crashes.
N $BF20 Frame #N$01.
  $BF20,$40,$04 #UDGARRAY4,$47,$02,$04($BF20-$BF43-$01-$20)(explosion-1)
N $BF60 Frame #N$02.
  $BF60,$40,$04 #UDGARRAY4,$47,$02,$04($BF60-$BF83-$01-$20)(explosion-2)
N $BFA0 Frame #N$03.
  $BFA0,$40,$04 #UDGARRAY4,$47,$02,$04($BFA0-$BFC3-$01-$20)(explosion-3)
N $BFE0 Frame #N$04.
  $BFE0,$40,$04 #UDGARRAY4,$47,$02,$04($BFE0-$C003-$01-$20)(explosion-4)

u $C020
  $C020,$10

c $C030 Draw Tile
@ $C030 label=Draw_Tile
D $C030 Draws a character from the set at *#SKOOLKID$5C36(CHARS) straight
. on to the screen, coloured with *#SKOOLKID$5C8F(ATTR_T).
R $C030 A Character code
R $C030 B Row
R $C030 C Column
  $C030,$0C Multiply the row and the column by #N$08.
  $C03C,$01 Stash the character code on the stack.
  $C03D,$04 Convert the row into the pixel line up from the bottom of the
. screen.
  $C041,$04 Write the pixel position to *#R$C07E.
  $C045,$01 Restore the character code from the stack.
  $C046,$10 #REGbc=#REGa*#N$08.
  $C056,$04 Point #REGhl at the character's graphic data.
  $C05A,$04 Fetch the pixel position from *#R$C07E.
  $C05E,$01 Stash the graphic data pointer on the stack.
  $C05F,$03 Find the screen address using #SKOOLKID$22AA(PIXEL_ADD).
  $C062,$01 Restore the graphic data pointer into #REGde.
  $C063,$02 Set a counter in #REGb for the #N$08 pixel lines.
  $C065,$01 Stash the screen address on the stack.
@ $C066 label=Draw_Tile_Loop
  $C066,$02 Copy a byte of the graphic data to the screen.
  $C068,$02 Move down a pixel line, and on to the next byte of the graphic data.
  $C06A,$02 Decrease the counter by one and loop back to #R$C066 until it is
. zero.
  $C06C,$01 Restore the screen address from the stack.
  $C06D,$07 Convert it into the attribute buffer address.
  $C074,$02,b$01 Keep only bits 0-1.
  $C076,$02,b$01 Set bits 3, 4 and 6.
  $C078,$01 Write it back to #REGh.
  $C079,$04 Write *#SKOOLKID$5C8F(ATTR_T) to the attribute buffer.
  $C07D,$01 Return.

g $C07E Tile Position
@ $C07E label=Tile_Position
D $C07E The pixel position of the tile being drawn by #R$C030.
W $C07E,$02

u $C080
  $C080,$2A

c $C0AA Draw Control Panel
@ $C0AA label=Draw_Control_Panel
D $C0AA Prints the tiles at #R$5B00 to the bottom third of the screen, then
. colours them using the runs of attributes at #R$5BC8.
N $C0AA These are the last two bytes of a call to #SKOOLKID$0D6B(CLS), which
. this entry point skips.
  $C0AA,$02 These instructions do nothing useful here.
  $C0AC,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $C0B1,$06 Copy *#R$EDE7 to *#R$EDE9.
  $C0B7,$0A Write #N$A9 to *#SKOOLKID$5C36(CHARS)+#N$01.
  $C0C1,$0A Write #N$F8 to *#SKOOLKID$5C36(CHARS).
  $C0CB,$06 Write #R$5B00 to *#R$ED2C.
  $C0D1,$16 Print at row #N($10), column #N$00.
N $C0E7 This loop prints one tile at a time.
N $C0E7 The tiles are printed with the same INK and PAPER, so they can't be
. seen until they're coloured.
@ $C0E7 label=Draw_Control_Panel_Tiles
  $C0E7,$2B Print PAPER #INK($00), INK #INK($00), character the byte at *#R$ED2C
. plus #N$07.
  $C112,$0E Increment *#R$ED2C.
  $C120,$10 Jump to #R$C133 if *#R$ED2C is greater than or equal to #R$5BC0.
  $C130,$03 Jump to #R$C0E7.
N $C133 Colour the control panel.
@ $C133 label=Draw_Control_Panel_Colour
  $C133,$06 Write #N($0000,$04,$04) to *#R$ED3C.
  $C139,$0A Write #N$00 to *#SKOOLKID$5C36(CHARS).
  $C143,$0A Write #N$3C to *#SKOOLKID$5C36(CHARS)+#N$01.
  $C14D,$06 Write #N$5A00 (attribute buffer) to *#R$ED2C.
N $C153 This loop handles one run of attributes at a time.
N $C153 Each run is a colour, followed by the number of squares to give it.
@ $C153 label=Draw_Control_Panel_Run
  $C153,$11 Write *(#R$5BC8 plus *#R$ED3C) to *#R$ECF4.
  $C164,$11 Write *(#R$5BC8(#N$5BC9) plus *#R$ED3C) to *#R$ECFC.
  $C175,$0E Increase *#R$ED3C by #N($0002,$04,$04).
  $C183,$06 Write #N($0001,$04,$04) to *#R$ED34.
  $C189,$10 Jump to #R$C19C if *#R$ECF4 is not equal to #N($00FF,$04,$04).
  $C199,$03 Jump to #R$C1E0.
N $C19C This isn't the end of the list, so colour this run of squares.
@ $C19C label=Draw_Control_Panel_Attributes
  $C19C,$0A Write *#R$ECF4 to the address held in *#R$ED2C.
  $C1A6,$0E Increment *#R$ED34.
  $C1B4,$0E Increment *#R$ED2C.
  $C1C2,$18 Jump to #R$C1DD if *#R$ED34 is greater than or equal to *#R$ECFC
. plus #N($0001,$04,$04).
  $C1DA,$03 Jump to #R$C19C.
N $C1DD The run is finished, so fetch the next one.
@ $C1DD label=Draw_Control_Panel_Next_Run
  $C1DD,$03 Jump to #R$C153.
N $C1E0 The end of the list has been reached, so the control panel is
. finished.
@ $C1E0 label=Draw_Control_Panel_Return
  $C1E0,$01 Return.

u $C1E1
  $C1E1,$04

c $C1E5 Handle Room Ten
@ $C1E5 label=Handle_Room_Ten
D $C1E5 Called every time round the main loop while the helicopter is in room
. #N$0A. Animates the tiles at row #N($08), column #N($0B), and every so often
. plays the glow from #R$93A8 with a falling and rising tone.
N $C1E5 These are the last two bytes of a call to #SKOOLKID$0D6B(CLS), which
. this entry point skips.
  $C1E5,$02 These instructions do nothing useful here.
  $C1E7,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $C1EC,$06 Copy *#R$EDE7 to *#R$EDE9.
  $C1F2,$13 Jump to #R$C208 if *#R$E7D9 is non-zero.
  $C205,$03 Jump to #R$C225.
N $C208 The animation is paused, so just count down the delay.
@ $C208 label=Handle_Room_Ten_Wait
  $C208,$1A Decrease *#R$E7D9 by one.
  $C222,$03 Jump to #R$C3A3.
N $C225 The animation is running. This counter can skip a frame when it gets
. down to #N($01), but it is set back to #N$03 every time a frame is drawn.
@ $C225 label=Handle_Room_Ten_Animate
  $C225,$1A Decrease *#R$E7DB by one.
  $C23F,$13 Jump to #R$C255 if *#R$E7DB is not equal to #N$01.
  $C252,$03 Jump to #R$C3A3.
N $C255 Draw the current frame of the animation.
@ $C255 label=Handle_Room_Ten_Draw_Tiles
  $C255,$0A Write #N$03 to *#R$E7DB.
  $C25F,$0A Write #N$E8 to *#SKOOLKID$5C36(CHARS).
  $C269,$0A Write #N$A8 to *#SKOOLKID$5C36(CHARS)+#N$01.
  $C273,$88 Print at row #N($08), column #N($0B), PAPER #INK($00), INK
. #INK($07), character *#R$E7D7 plus #N($20), character *#R$E7D7 plus #N($21),
. at row #N($09), column #N($0B), character *#R$E7D7 plus #N($22), character
. *#R$E7D7 plus #N$23.
  $C2FB,$13 Jump to #R$C311 if *#R$E7D8 is not equal to #N$02.
  $C30E,$03 Jump to #R$C355.
N $C311 The animation is running forwards, so move on a frame. After the last
. one, turn it round and play the glow.
@ $C311 label=Handle_Room_Ten_Next_Frame
  $C311,$17 Increase *#R$E7D7 by #N$04.
  $C328,$13 Jump to #R$C352 if *#R$E7D7 is not equal to #N$21.
  $C33B,$0A Write #N$02 to *#R$E7D8.
  $C345,$0A Write #N$1D to *#R$E7D7.
  $C34F,$03 Call #R$C3A4.
@ $C352 label=Handle_Room_Ten_Next_Frame_Done
  $C352,$03 Jump to #R$C3A3.
N $C355 The animation is running backwards, so move back a frame. After the
. first one, turn it round and start the pause.
@ $C355 label=Handle_Room_Ten_Previous_Frame
  $C355,$1A Decrease *#R$E7D7 by #N$04.
  $C36F,$13 Jump to #R$C3A3 if *#R$E7D7 is not equal to #N$01.
  $C382,$0A Write #N$01 to *#R$E7D8.
  $C38C,$0A Write #N$01 to *#R$E7D7.
  $C396,$0D Write *#R$E7DA to *#R$E7D9.
@ $C3A3 label=Handle_Room_Ten_Return
  $C3A3,$01 Return.
N $C3A4 Play the glow. This is only called from the end of the animation
. above.
N $C3A4 #HTML(#AUDIO0(glow.wav)(#INCLUDE(Glow)))
@ $C3A4 label=Handle_Room_Ten_Glow
  $C3A4,$06 Write #N($0041,$04,$04) to *#R$EC64.
  $C3AA,$21 Loop *#R$EC2C from #N($0001,$04,$04) to #N($0007,$04,$04) in steps
. of #N($0001,$04,$04).
  $C3CB,$03 Call #R$C685.
  $C3CE,$0B Sound the speaker for *#R$EC2C cycles with a pitch delay of
. *#R$EC2C.
  $C3D9,$1F Move *#R$EC2C on by its step and loop back while it hasn't passed
. its limit.
@ $C3EF label=Handle_Room_Ten_Glow_Rise_Test_Limit
  $C3F8,$25 Loop *#R$EC2C from #N($0007,$04,$04) to #N($0000,$04,$04) in steps
. of minus #N$01.
  $C41D,$03 Call #R$C685.
  $C420,$0B Sound the speaker for *#R$EC2C cycles with a pitch delay of
. *#R$EC2C.
  $C42B,$1F Move *#R$EC2C on by its step and loop back while it hasn't passed
. its limit.
@ $C441 label=Handle_Room_Ten_Glow_Fall_Test_Limit
  $C44A,$06 Write #N($0020,$04,$04) to *#R$EC6C.
  $C450,$06 Write #N($0007,$04,$04) to *#R$EC2C.
  $C456,$06 Write #N($0020,$04,$04) to *#R$EC64.
  $C45C,$03 Call #R$C685.
  $C45F,$06 Write #R$94F2 to *#R$EC84.
  $C465,$21 Loop *#R$EC2C from #N($0001,$04,$04) to #N($0009,$04,$04) in steps
. of #N($0001,$04,$04).
  $C486,$03 Call #R$C607.
  $C489,$26 Write the byte at *#R$EC84 plus (#N$0100 multiplied by *(*#R$EC84
. plus #N($0001,$04,$04))) to *#R$ED2C.
  $C4AF,$09 Write the byte at *#R$ED2C to *#R$EBF4.
  $C4B8,$0E Increment *#R$ED2C.
  $C4C6,$0E Increase *#R$EC84 by #N($0002,$04,$04).
  $C4D4,$03 Call #R$C514.
  $C4D7,$1F Move *#R$EC2C on by its step and loop back while it hasn't passed
. its limit.
@ $C4ED label=Handle_Room_Ten_Glow_Frames_Test_Limit
  $C4F6,$13 Jump to #R$C513 if *#R$9211 is less than or equal to #N$55.
  $C509,$0A Write #N$01 to *#R$E7A5.
@ $C513 label=Handle_Room_Ten_Glow_Return
  $C513,$01 Return.

c $C514 Show Glow Frame
@ $C514 label=Show_Glow_Frame
D $C514 Copies a frame from #R$93A8 to the attribute buffer, #N$0D squares
. wide, starting at #N$584D (attribute buffer).
R $C514 ED2C Address of the frame's attributes
R $C514 EBF4 Number of rows
  $C514,$06 Write #N($0001,$04,$04) to *#R$ED54.
  $C51A,$06 Write #N$584D (attribute buffer) to *#R$EC34.
  $C520,$06 Write #N($0001,$04,$04) to *#R$EC3C.
@ $C526 label=Show_Glow_Frame_Loop
  $C526,$0D Write the byte at *#R$ED2C to the address held in *#R$EC34.
  $C533,$0E Increment *#R$ED2C.
  $C541,$0E Increment *#R$ED54.
  $C54F,$0E Increment *#R$EC34.
  $C55D,$10 Jump to #R$C5A3 if *#R$ED54 is not equal to #N($000E,$04,$04).
  $C56D,$06 Write #N($0001,$04,$04) to *#R$ED54.
  $C573,$0E Increase *#R$EC34 by #N($0013,$04,$04).
  $C581,$0E Increment *#R$EC3C.
  $C58F,$10 Jump to #R$C5A3 if *#R$EC3C is less than or equal to *#R$EBF4.
  $C59F,$03 Call #R$C5A6.
  $C5A2,$01 Return.
N $C5A3 There are more squares to copy, so go round again.
@ $C5A3 label=Show_Glow_Frame_Next
  $C5A3,$03 Jump to #R$C526.

c $C5A6 Play Glow Sound
@ $C5A6 label=Play_Glow_Sound
D $C5A6 Plays forty random clicks, each followed by a fixed one.
N $C5A6 #HTML(#AUDIO0(glow-noise.wav)(#INCLUDE(GlowNoise)))
  $C5A6,$21 Loop *#R$EC3C from #N($0001,$04,$04) to #N($0028,$04,$04) in steps
. of #N($0001,$04,$04).
  $C5C7,$15 Sound the speaker for #N$01 cycles with a pitch delay of the high
. byte of a random number.
  $C5DC,$0B Sound the speaker for #N$01 cycles with a pitch delay of #N$96.
  $C5E7,$1F Move *#R$EC3C on by its step and loop back while it hasn't passed
. its limit.
@ $C5FD label=Play_Glow_Sound_Test_Limit
  $C606,$01 Return.

c $C607 Clear Glow
@ $C607 label=Clear_Glow
D $C607 Fills the area used by the glow, #N$0D squares wide by eight rows
. starting at #N$586D (attribute buffer), with #COLOUR$07.
  $C607,$06 Write #N($0001,$04,$04) to *#R$ED54.
  $C60D,$06 Write #N$586D (attribute buffer) to *#R$EC34.
  $C613,$06 Write #N($0001,$04,$04) to *#R$EC3C.
@ $C619 label=Clear_Glow_Loop
  $C619,$0A Write #N$07 to the address held in *#R$EC34.
  $C623,$0E Increment *#R$ED54.
  $C631,$0E Increment *#R$EC34.
  $C63F,$10 Jump to #R$C682 if *#R$ED54 is not equal to #N($000E,$04,$04).
  $C64F,$06 Write #N($0001,$04,$04) to *#R$ED54.
  $C655,$0E Increase *#R$EC34 by #N($0013,$04,$04).
  $C663,$0E Increment *#R$EC3C.
  $C671,$10 Jump to #R$C682 if *#R$EC3C is less than or equal to
. #N($0008,$04,$04).
  $C681,$01 Return.
N $C682 There are more squares to fill, so go round again.
@ $C682 label=Clear_Glow_Next
  $C682,$03 Jump to #R$C619.

c $C685 Print Glow Diagonal
@ $C685 label=Print_Glow_Diagonal
D $C685 Prints a character diagonally up and to the right, from row #N($08),
. column #N$0C to row #N($03), column #N$11.
R $C685 EC64 Character code
R $C685 EC2C INK
  $C685,$06 Write #N($000C,$04,$04) to *#R$ED2C.
  $C68B,$06 Write #N($0008,$04,$04) to *#R$ED34.
@ $C691 label=Print_Glow_Diagonal_Loop
  $C691,$30 Print at row *#R$ED34, column *#R$ED2C, INK (*#R$EC2C), PAPER
. #INK($00), character *#R$EC64.
  $C6C1,$11 Decrease *#R$ED34 by one.
  $C6D2,$0E Increment *#R$ED2C.
  $C6E0,$10 Jump to #R$C6F3 if *#R$ED2C is greater than or equal to
. #N($0012,$04,$04).
  $C6F0,$03 Jump to #R$C691.
N $C6F3 The top of the diagonal has been reached.
@ $C6F3 label=Print_Glow_Diagonal_Return
  $C6F3,$01 Return.

u $C6F4
  $C6F4,$05

c $C6F9 Fire Gun
@ $C6F9 label=Fire_Gun
D $C6F9 Called every time round the main loop while the helicopter is in room
. #N$0B or #N$0C. Turns the gun to face the helicopter and fires a bullet at it.
N $C6F9 These are the last two bytes of a call to #SKOOLKID$0D6B(CLS), which
. this entry point skips.
  $C6F9,$02 These instructions do nothing useful here.
  $C6FB,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $C700,$06 Copy *#R$EDE7 to *#R$EDE9.
  $C706,$0A Write #N$00 to *#SKOOLKID$5C36(CHARS).
  $C710,$0A Write #N$3C to *#SKOOLKID$5C36(CHARS)+#N$01.
  $C71A,$13 Jump to #R$C730 if *#R$E7CB is non-zero.
  $C72D,$03 Jump to #R$C74D.
N $C730 The gun is waiting before it can fire again, so just count down the
. delay.
@ $C730 label=Fire_Gun_Wait
  $C730,$1A Decrease *#R$E7CB by one.
  $C74A,$03 Jump to #R$C90B.
N $C74D The gun isn't waiting, so see whether there is a bullet in flight.
@ $C74D label=Fire_Gun_Test_Bullet
  $C74D,$13 Jump to #R$C763 if *#R$E7CC is less than or equal to #N$01.
  $C760,$03 Jump to #R$C77C.
N $C763 The bullet's column is #N$01 or less. Zero means that there is no
. bullet, so the gun can aim.
@ $C763 label=Fire_Gun_Test_Ready
  $C763,$13 Jump to #R$C779 if *#R$E7CC is non-zero.
  $C776,$03 Jump to #R$C920.
N $C779 The bullet has reached the edge of the room, so remove it.
@ $C779 label=Fire_Gun_Reached_Edge
  $C779,$03 Jump to #R$C7A3.
N $C77C The bullet is in flight, so check what is in front of it.
@ $C77C label=Fire_Gun_Test_Hit
  $C77C,$14 Write the attribute at row *#R$E7CD, column *#R$E7CC to *#R$EC2C.
  $C790,$10 Jump to #R$C7A3 if *#R$EC2C is not equal to #N($0007,$04,$04).
  $C7A0,$03 Jump to #R$C816.
N $C7A3 The bullet has hit something or reached the edge, so remove it with a
. click.
N $C7A3 #HTML(#AUDIO0(bullet-click.wav)(#INCLUDE(BulletClick)))
@ $C7A3 label=Fire_Gun_Remove_Bullet
  $C7A3,$0B Sound the speaker for #N$01 cycles with a pitch delay of #N$64.
  $C7AE,$42 Print at row *#R$E7CD plus *#R$E7D0, column *#R$E7CC plus *#R$E7CF,
. INK #INK($07), PAPER #INK($00), then the string that follows.
B $C7F0,$02 String terminated by a quote mark.
  $C7F2,$0A Finish the print.
N $C7FC The gun also comes here after turning, so it has to wait before it can
. fire.
N $C7FC Start the delay, and make sure that there is no bullet.
@ $C7FC label=Fire_Gun_Reset
  $C7FC,$0D Write *#R$E7CA to *#R$E7CB.
  $C809,$0A Write #N$00 to *#R$E7CC.
  $C813,$03 Jump to #R$C90B.
N $C816 The way ahead is clear. If the bullet has only just been fired then
. there is no old one to rub out.
@ $C816 label=Fire_Gun_Test_New_Bullet
  $C816,$13 Jump to #R$C836 if *#R$E7D6 is not equal to #N$01.
  $C829,$0A Write #N$00 to *#R$E7D6.
  $C833,$03 Jump to #R$C884.
N $C836 Rub out the bullet from its old position.
@ $C836 label=Fire_Gun_Erase_Bullet
  $C836,$42 Print at row *#R$E7CD plus *#R$E7D0, column *#R$E7CC plus *#R$E7CF,
. INK #INK($07), PAPER #INK($00), then the string that follows.
B $C878,$02 String terminated by a quote mark.
  $C87A,$0A Finish the print.
N $C884 A new bullet has nothing to rub out, so it joins here.
N $C884 Draw the bullet, then work out where it goes next.
@ $C884 label=Fire_Gun_Draw_Bullet
  $C884,$0A Write #N$28 to *#SKOOLKID$5C36(CHARS).
  $C88E,$0A Write #N$A4 to *#SKOOLKID$5C36(CHARS)+#N$01.
  $C898,$39 Print at row *#R$E7CD, column *#R$E7CC, PAPER #INK($00), INK
. #INK($07), character *#SKOOLKID$5C7B(UDG).
  $C8D1,$1D Decrease *#R$E7CC by *#R$E7CF.
  $C8EE,$1D Decrease *#R$E7CD by *#R$E7D0.
@ $C90B label=Fire_Gun_Done
  $C90B,$0A Write #N$00 to *#SKOOLKID$5C36(CHARS).
  $C915,$0A Write #N$3C to *#SKOOLKID$5C36(CHARS)+#N$01.
  $C91F,$01 Return.
N $C920 There is no bullet, so aim at the helicopter. The gun fires if it is
. already facing the right way, or turns towards it if not.
@ $C920 label=Fire_Gun_Aim
  $C920,$0A Write #N$01 to *#R$E7D6.
  $C92A,$16 Jump to #R$C943 if *#R$E7D5 is less than or equal to *#R$E7C8.
  $C940,$03 Jump to #R$C9C8.
N $C943 The helicopter is no higher than the gun, so the gun needs to face
. left.
@ $C943 label=Fire_Gun_Aim_Left
  $C943,$13 Jump to #R$C9A8 if *#R$E7D3 is not equal to #N$01.
  $C956,$1A Write *#R$E7D1 minus #N$01 to *#R$E7CC.
  $C970,$17 Write *#R$E7D2 plus #N$01 to *#R$E7CD.
  $C987,$0A Write #N$50 to *#SKOOLKID$5C7B(UDG).
  $C991,$0A Write #N$01 to *#R$E7CF.
  $C99B,$0A Write #N$00 to *#R$E7D0.
  $C9A5,$03 Jump to #R$C90B.
N $C9A8 The gun isn't facing left yet, so turn it one step that way.
@ $C9A8 label=Fire_Gun_Turn_Left
  $C9A8,$1A Decrease *#R$E7D3 by one.
  $C9C2,$03 Call #R$CADB.
  $C9C5,$03 Jump to #R$C7FC.
N $C9C8 The helicopter is higher than the gun, so choose between aiming
. diagonally and straight up.
@ $C9C8 label=Fire_Gun_Test_Column
  $C9C8,$16 Jump to #R$C9E1 if *#R$E7A4 is less than or equal to *#R$E7C9.
  $C9DE,$03 Jump to #R$CA59.
N $C9E1 The helicopter is to the left of the gun, so the gun needs to face
. diagonally.
@ $C9E1 label=Fire_Gun_Aim_Diagonal
  $C9E1,$13 Jump to #R$CA49 if *#R$E7D3 is not equal to #N$02.
  $C9F4,$0A Write #N$4F to *#SKOOLKID$5C7B(UDG).
  $C9FE,$1A Write *#R$E7D1 minus #N$01 to *#R$E7CC.
  $CA18,$1A Write *#R$E7D2 minus #N$01 to *#R$E7CD.
  $CA32,$0A Write #N$01 to *#R$E7CF.
  $CA3C,$0A Write #N$01 to *#R$E7D0.
  $CA46,$03 Jump to #R$C90B.
N $CA49 The gun isn't facing diagonally yet, so turn it that way.
@ $CA49 label=Fire_Gun_Turn_Diagonal
  $CA49,$0A Write #N$02 to *#R$E7D3.
  $CA53,$03 Call #R$CADB.
  $CA56,$03 Jump to #R$C7FC.
N $CA59 The helicopter isn't to the left of the gun, so the gun needs to face
. straight up.
@ $CA59 label=Fire_Gun_Aim_Up
  $CA59,$13 Jump to #R$CABE if *#R$E7D3 is not equal to #N$03.
  $CA6C,$0A Write #N$51 to *#SKOOLKID$5C7B(UDG).
  $CA76,$17 Write *#R$E7D1 plus #N$02 to *#R$E7CC.
  $CA8D,$1A Write *#R$E7D2 minus #N$01 to *#R$E7CD.
  $CAA7,$0A Write #N$00 to *#R$E7CF.
  $CAB1,$0A Write #N$01 to *#R$E7D0.
  $CABB,$03 Jump to #R$C90B.
N $CABE The gun isn't facing up yet, so turn it one step that way.
@ $CABE label=Fire_Gun_Turn_Up
  $CABE,$17 Increment *#R$E7D3.
  $CAD5,$03 Call #R$CADB.
  $CAD8,$03 Jump to #R$C7FC.

c $CADB Draw Gun
@ $CADB label=Draw_Gun
D $CADB Draws the gun at the position held at #R$E7D1, facing in the
. direction held at *#R$E7D3.
  $CADB,$28 Print at row *#R$E7D2, column *#R$E7D1, PAPER #INK($00), INK
. #INK($00), then the string that follows.
B $CB03,$04 String terminated by a quote mark.
  $CB07,$0A Finish the print.
  $CB11,$0A Write #N$A0 to *#SKOOLKID$5C36(CHARS)+#N$01.
  $CB1B,$0A Write #N$28 to *#SKOOLKID$5C36(CHARS).
  $CB25,$32 Print at row *#R$E7D2 plus #N($01), column *#R$E7D1, PAPER
. #INK($00), INK #INK($05), then the string that follows.
B $CB57,$04 String terminated by a quote mark.
  $CB5B,$0A Finish the print.
  $CB65,$0A Write #N$A4 to *#SKOOLKID$5C36(CHARS)+#N$01.
  $CB6F,$0A Write #N$38 to *#SKOOLKID$5C36(CHARS).
  $CB79,$13 Jump to #R$CBCE if *#R$E7D3 is not equal to #N$01.
  $CB8C,$32 Print at row *#R$E7D2 plus #N($01), column *#R$E7D1, PAPER
. #INK($00), INK #INK($05), then the string that follows.
B $CBBE,$03 String terminated by a quote mark.
  $CBC1,$0A Finish the print.
  $CBCB,$03 Jump to #R$CCAA.
N $CBCE The gun isn't facing left, so check whether it is facing up.
@ $CBCE label=Draw_Gun_Test_Up
  $CBCE,$13 Jump to #R$CC50 if *#R$E7D3 is not equal to #N$03.
  $CBE1,$3C Print at row *#R$E7D2 plus #N($01), column *#R$E7D1 plus #N($02),
. PAPER #INK($00), INK #INK($05), then the string that follows.
B $CC1D,$02 String terminated by a quote mark.
  $CC1F,$22 Print at row *#R$E7D2, column *#R$E7D1 plus #N($02), then the string
. that follows.
B $CC41,$02 String terminated by a quote mark.
  $CC43,$0A Finish the print.
  $CC4D,$03 Jump to #R$CCAA.
N $CC50 The gun is facing diagonally.
@ $CC50 label=Draw_Gun_Diagonal
  $CC50,$32 Print at row *#R$E7D2 plus #N($01), column *#R$E7D1, PAPER
. #INK($00), INK #INK($05), then the string that follows.
B $CC82,$03 String terminated by a quote mark.
  $CC85,$18 Print at row *#R$E7D2, column *#R$E7D1, then the string that
. follows.
B $CC9D,$03 String terminated by a quote mark.
  $CCA0,$0A Finish the print.
@ $CCAA label=Draw_Gun_Done
  $CCAA,$03 Jump to #R$C90B.

u $CCAD
  $CCAD,$0A

c $CCB7 Handle Room Sixteen
@ $CCB7 label=Handle_Room_Sixteen
D $CCB7 Called every time round the main loop while the helicopter is in room
. #N$10. Grows a pair of beams across the room, one on row #N$06 and one on row
. #N($0B), a character at a time.
N $CCB7 These are the last two bytes of a call to #SKOOLKID$0D6B(CLS), which
. this entry point skips.
  $CCB7,$02 These instructions do nothing useful here.
  $CCB9,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $CCBE,$06 Copy *#R$EDE7 to *#R$EDE9.
  $CCC4,$13 Jump to #R$CCDA if *#R$E7C6 is non-zero.
  $CCD7,$03 Jump to #R$CD1E.
N $CCDA The beams are waiting to start again, so count down the delay. When it
. runs out, set them back to the first column.
@ $CCDA label=Handle_Room_Sixteen_Wait
  $CCDA,$1A Decrease *#R$E7C6 by one.
  $CCF4,$13 Jump to #R$CD1B if *#R$E7C6 is non-zero.
  $CD07,$0A Write #N$07 to *#R$E7C4.
  $CD11,$0A Write #N$01 to *#R$E7C5.
@ $CD1B label=Handle_Room_Sixteen_Wait_Done
  $CD1B,$03 Jump to #R$CECB.
N $CD1E The beams are growing, so check whether they have reached the last
. column.
@ $CD1E label=Handle_Room_Sixteen_Test_End
  $CD1E,$13 Jump to #R$CD34 if *#R$E7C4 is not equal to #N$11.
  $CD31,$03 Jump to #R$CECC.
N $CD34 There is further to go, so draw both of the beams as far as they have
. reached.
@ $CD34 label=Handle_Room_Sixteen_Grow
  $CD34,$0A Write #N$28 to *#SKOOLKID$5C36(CHARS).
  $CD3E,$0A Write #N$A0 to *#SKOOLKID$5C36(CHARS)+#N$01.
  $CD48,$06 Write #N($0007,$04,$04) to *#R$EC34.
  $CD4E,$13 Jump to #R$CD64 if *#R$E7C4 is not equal to #N$07.
  $CD61,$03 Jump to #R$CDF3.
N $CD64 Draw the body of both beams, one column at a time.
@ $CD64 label=Handle_Room_Sixteen_Beam_Loop
  $CD64,$6B Print at row #N($06), column *#R$EC34, PAPER #INK($00), INK (#N$03
. plus *#R$E7C5), character #N$6F plus *#R$E7C5, at row #N($0B), column *#R$EC34
. plus #N($02), character #N$6F plus *#R$E7C5.
  $CDCF,$0E Increment *#R$EC34.
  $CDDD,$13 Jump to #R$CDF3 if *#R$EC34 is greater than or equal to *#R$E7C4.
  $CDF0,$03 Jump to #R$CD64.
N $CDF3 Draw the tips of both beams, which have four frames for each column.
N $CDF3 #HTML(#AUDIO0(beam-grow.wav)(#INCLUDE(BeamGrow)))
@ $CDF3 label=Handle_Room_Sixteen_Beam_Tip
  $CDF3,$0E Sound the speaker for #N$01 cycles with a pitch delay of *#R$E7C5.
  $CE01,$6B Print at row #N($06), column *#R$EC34, PAPER #INK($00), INK (#N$03
. plus *#R$E7C5), character #N$72 plus *#R$E7C5, at row #N($0B), column *#R$EC34
. plus #N($02), character #N$72 plus *#R$E7C5.
  $CE6C,$17 Increment *#R$E7C5.
  $CE83,$13 Jump to #R$CEB7 if *#R$E7C5 is not equal to #N$05.
  $CE96,$0A Write #N$01 to *#R$E7C5.
  $CEA0,$17 Increment *#R$E7C4.
N $CEB7 The tips are drawn, and the next frame for them has been chosen.
N $CEB7 Put the font back to normal.
@ $CEB7 label=Handle_Room_Sixteen_Reset_Font
  $CEB7,$0A Write #N$00 to *#SKOOLKID$5C36(CHARS).
  $CEC1,$0A Write #N$3C to *#SKOOLKID$5C36(CHARS)+#N$01.
@ $CECB label=Handle_Room_Sixteen_Return
  $CECB,$01 Return.
N $CECC The beams have reached the last column, so rub them out and start the
. delay.
@ $CECC label=Handle_Room_Sixteen_Clear_Beams
  $CECC,$03 Call #R$CF47.
  $CECF,$0A Write #N$00 to *#SKOOLKID$5C36(CHARS).
  $CED9,$0A Write #N$3C to *#SKOOLKID$5C36(CHARS)+#N$01.
  $CEE3,$22 Print at row #N($06), column #N($07), PAPER #INK($00), INK
. #INK($07), then the string that follows.
B $CF05,$0B String terminated by a quote mark.
  $CF10,$12 Print at row #N($0B), column #N($09), then the string that follows.
B $CF22,$0B String terminated by a quote mark.
  $CF2D,$0A Finish the print.
  $CF37,$0D Write *#R$E7C7 to *#R$E7C6.
  $CF44,$03 Jump to #R$CECB.
N $CF47 Play a series of tones, each one higher than the last, before the
. beams disappear.
N $CF47 #HTML(#AUDIO0(beams-disappear.wav)(#INCLUDE(BeamsDisappear)))
@ $CF47 label=Handle_Room_Sixteen_Sound
  $CF47,$06 Write #N($001E,$04,$04) to *#R$EC2C.
@ $CF4D label=Handle_Room_Sixteen_Sound_Loop
  $CF4D,$0B Sound the speaker for *#R$EC2C cycles with a pitch delay of
. *#R$EC2C.
  $CF58,$0B Sound the speaker for #N$05 cycles with a pitch delay of #N$C8.
  $CF63,$11 Decrease *#R$EC2C by #N($0005,$04,$04).
  $CF74,$10 Jump to #R$CF87 if *#R$EC2C is less than or equal to
. #N($0000,$04,$04).
  $CF84,$03 Jump to #R$CF4D.
N $CF87 The last tone has been played.
@ $CF87 label=Handle_Room_Sixteen_Sound_Return
  $CF87,$01 Return.

u $CF88
  $CF88,$04

c $CF8C Sweep Rising Beam
@ $CF8C label=Sweep_Rising_Beam
D $CF8C Called every time round the main loop while the helicopter is in room
. #N$07. Moves a diagonal beam, which rises to the right, across the room.
N $CF8C These are the last two bytes of a call to #SKOOLKID$0D6B(CLS), which
. this entry point skips.
  $CF8C,$02 These instructions do nothing useful here.
  $CF8E,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $CF93,$06 Copy *#R$EDE7 to *#R$EDE9.
  $CF99,$0A Write #N$00 to *#SKOOLKID$5C36(CHARS).
  $CFA3,$0A Write #N$3C to *#SKOOLKID$5C36(CHARS)+#N$01.
  $CFAD,$13 Jump to #R$CFC3 if *#R$E7C1 is greater than or equal to #N$02.
  $CFC0,$03 Jump to #R$D007.
N $CFC3 The beam is waiting to start again, so count down the delay.
@ $CFC3 label=Sweep_Rising_Beam_Wait
  $CFC3,$1A Decrease *#R$E7C2 by one.
  $CFDD,$13 Jump to #R$D004 if *#R$E7C2 is non-zero.
  $CFF0,$0A Write #N$01 to *#R$E7C1.
  $CFFA,$0A Write #N$09 to *#R$E7C0.
@ $D004 label=Sweep_Rising_Beam_Wait_Done
  $D004,$03 Jump to #R$D174.
N $D007 The beam is crossing the room, so work out where this part of it
. starts.
@ $D007 label=Sweep_Rising_Beam_Position
  $D007,$09 Write *#R$E7C0 to *#R$EC2C.
  $D010,$1C Write (*#R$E7C0 minus #N($0009,$04,$04)) plus #N($000A,$04,$04) to
. *#R$EC34.
  $D02C,$10 Jump to #R$D053 if *#R$EC2C is not equal to #N($0003,$04,$04).
  $D03C,$06 Write #N($0004,$04,$04) to *#R$EC2C.
  $D042,$11 Decrease *#R$EC34 by one.
N $D053 The part of the beam which starts at column #N$03 is one square
. shorter. The rest join here with nothing to change.
N $D053 Choose what to print: the beam itself while it is being drawn, or
. spaces while it is being rubbed out.
@ $D053 label=Sweep_Rising_Beam_Choose_Character
  $D053,$0B Set INK to #INK$07.
  $D05E,$06 Write #N($0020,$04,$04) to *#R$ED2C.
  $D064,$13 Jump to #R$D09C if *#R$E7C1 is not equal to #N$01.
  $D077,$0A Write #N$30 to *#SKOOLKID$5C36(CHARS).
  $D081,$06 Write #N($007A,$04,$04) to *#R$ED2C.
  $D087,$0B Set INK to #INK$06.
  $D092,$0A Write #N$9A to *#SKOOLKID$5C36(CHARS)+#N$01.
@ $D09C label=Sweep_Rising_Beam_Loop
  $D09C,$28 Print at row *#R$EC34, column *#R$EC2C, PAPER #INK($00), character
. *#R$ED2C.
  $D0C4,$11 Decrease *#R$EC34 by one.
  $D0D5,$0E Increment *#R$EC2C.
  $D0E3,$1D Jump to #R$D103 if *#R$EC2C is greater than or equal to *#R$E7C0
. plus #N($0004,$04,$04).
  $D100,$03 Jump to #R$D09C.
N $D103 This part of the beam is finished, so move on for next time.
@ $D103 label=Sweep_Rising_Beam_Next
  $D103,$1A Decrease *#R$E7C0 by one.
  $D11D,$13 Jump to #R$D133 if *#R$E7C0 is less than or equal to #N$02.
  $D130,$03 Jump to #R$D174.
N $D133 The beam has crossed the room. If that was the pass which rubs it out,
. start the delay.
@ $D133 label=Sweep_Rising_Beam_Pass_Done
  $D133,$13 Jump to #R$D160 if *#R$E7C1 is non-zero.
  $D146,$0D Write *#R$E7C3 to *#R$E7C2.
  $D153,$0A Write #N$02 to *#R$E7C1.
  $D15D,$03 Jump to #R$D174.
N $D160 That was the pass which draws the beam, so go back to the start and
. rub it out next.
@ $D160 label=Sweep_Rising_Beam_Erase
  $D160,$0A Write #N$00 to *#R$E7C1.
  $D16A,$0A Write #N$09 to *#R$E7C0.
@ $D174 label=Sweep_Rising_Beam_Return
  $D174,$01 Return.

u $D175
  $D175,$06

c $D17B Sweep Falling Beam
@ $D17B label=Sweep_Falling_Beam
D $D17B Called every time round the main loop while the helicopter is in room
. #N$07. Moves a diagonal beam, which falls to the right, across the room.
N $D17B These are the last two bytes of a call to #SKOOLKID$0D6B(CLS), which
. this entry point skips.
  $D17B,$02 These instructions do nothing useful here.
  $D17D,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $D182,$06 Copy *#R$EDE7 to *#R$EDE9.
  $D188,$13 Jump to #R$D19E if *#R$E7BD is greater than or equal to #N$02.
  $D19B,$03 Jump to #R$D1E2.
N $D19E The beam is waiting to start again, so count down the delay.
@ $D19E label=Sweep_Falling_Beam_Wait
  $D19E,$1A Decrease *#R$E7BE by one.
  $D1B8,$13 Jump to #R$D1DF if *#R$E7BE is non-zero.
  $D1CB,$0A Write #N$01 to *#R$E7BD.
  $D1D5,$0A Write #N$16 to *#R$E7BC.
@ $D1DF label=Sweep_Falling_Beam_Wait_Done
  $D1DF,$03 Jump to #R$D35D.
N $D1E2 The beam is crossing the room, so work out where this part of it
. starts.
@ $D1E2 label=Sweep_Falling_Beam_Position
  $D1E2,$09 Write *#R$E7BC to *#R$EC2C.
  $D1EB,$1F Write #N($0007,$04,$04) minus (*#R$E7BC minus #N($0016,$04,$04)) to
. *#R$EC34.
  $D20A,$10 Jump to #R$D22E if *#R$EC2C is not equal to #N($001C,$04,$04).
  $D21A,$06 Write #N($001D,$04,$04) to *#R$EC2C.
  $D220,$0E Increment *#R$EC34.
N $D22E The part of the beam which starts at column #N$1C is one square
. shorter. The rest join here with nothing to change.
N $D22E Choose what to print: the beam itself while it is being drawn, or
. spaces while it is being rubbed out.
@ $D22E label=Sweep_Falling_Beam_Choose_Character
  $D22E,$0A Write #N$00 to *#SKOOLKID$5C36(CHARS).
  $D238,$0A Write #N$3C to *#SKOOLKID$5C36(CHARS)+#N$01.
  $D242,$0B Set INK to #INK$07.
  $D24D,$06 Write #N($0020,$04,$04) to *#R$ED2C.
  $D253,$13 Jump to #R$D28B if *#R$E7BD is not equal to #N$01.
  $D266,$0A Write #N$38 to *#SKOOLKID$5C36(CHARS).
  $D270,$0B Set INK to #INK$06.
  $D27B,$06 Write #N($0028,$04,$04) to *#R$ED2C.
  $D281,$0A Write #N$9D to *#SKOOLKID$5C36(CHARS)+#N$01.
@ $D28B label=Sweep_Falling_Beam_Loop
  $D28B,$28 Print at row *#R$EC34, column *#R$EC2C, PAPER #INK($00), character
. *#R$ED2C.
  $D2B3,$0E Increment *#R$EC34.
  $D2C1,$0E Increment *#R$EC2C.
  $D2CF,$1D Jump to #R$D2EF if *#R$EC2C is greater than or equal to *#R$E7BC
. plus #N($0004,$04,$04).
  $D2EC,$03 Jump to #R$D28B.
N $D2EF This part of the beam is finished, so move on for next time.
@ $D2EF label=Sweep_Falling_Beam_Next
  $D2EF,$17 Increment *#R$E7BC.
  $D306,$13 Jump to #R$D31C if *#R$E7BC is greater than or equal to #N$1D.
  $D319,$03 Jump to #R$D35D.
N $D31C The beam has crossed the room. If that was the pass which rubs it out,
. start the delay.
@ $D31C label=Sweep_Falling_Beam_Pass_Done
  $D31C,$13 Jump to #R$D349 if *#R$E7BD is non-zero.
  $D32F,$0D Write *#R$E7BF to *#R$E7BE.
  $D33C,$0A Write #N$02 to *#R$E7BD.
  $D346,$03 Jump to #R$D35D.
N $D349 That was the pass which draws the beam, so go back to the start and
. rub it out next.
@ $D349 label=Sweep_Falling_Beam_Erase
  $D349,$0A Write #N$00 to *#R$E7BD.
  $D353,$0A Write #N$16 to *#R$E7BC.
@ $D35D label=Sweep_Falling_Beam_Return
  $D35D,$01 Return.

u $D35E
  $D35E,$0A

c $D368 Set Up Room
@ $D368 label=Set_Up_Room
D $D368 Sets the starting values used by the handlers for the current room.
  $D368,$03 Fetch the room number from *#R$E809.
  $D36B,$04 Jump to #R$D38C if this is room #N$07.
  $D36F,$04 Jump to #R$D3BE if this is room #N$08.
  $D373,$04 Jump to #R$D3EF if this is room #N$0A.
  $D377,$05 Jump to #R$D41E if this is room #N$0B.
  $D37C,$05 Jump to #R$D45D if this is room #N$0C.
  $D381,$05 Jump to #R$D4A1 if this is room #N$0E.
  $D386,$05 Jump to #R$D4D6 if this is room #N$10.
  $D38B,$01 Return.
N $D38C Room #N$07.
@ $D38C label=Set_Up_Room_Seven
  $D38C,$08 Write #N$02 to *#R$E7BD and *#R$E7C1.
  $D394,$05 Write #N$19 to *#R$E7BE.
  $D399,$05 Write #N$14 to *#R$E7C2.
  $D39E,$05 Write #N$0E to *#R$E7C3.
  $D3A3,$08 Write #N$01 to *#R$E7DE and *#R$E7DF.
  $D3AB,$05 Write #N$0B to *#R$E7E0.
  $D3B0,$08 Write #N$09 to *#R$E7E1 and *#R$E7E3.
  $D3B8,$05 Write #N$17 to *#R$E7E2.
  $D3BD,$01 Return.
N $D3BE Room #N$08.
@ $D3BE label=Set_Up_Room_Eight
  $D3BE,$05 Write #N$13 to *#R$E7B3.
  $D3C3,$05 Write #N$06 to *#R$E7B4.
  $D3C8,$05 Write #N$07 to *#R$E7B5.
  $D3CD,$08 Write #N$0A to *#R$E7B6 and *#R$E7AE.
  $D3D5,$05 Write #N$14 to *#R$E7B7.
  $D3DA,$05 Write #N$0D to *#R$E7AF.
  $D3DF,$05 Write #N$09 to *#R$E7B0.
  $D3E4,$05 Write #N$28 to *#R$E7B1.
  $D3E9,$05 Write #N$21 to *#R$E7B2.
  $D3EE,$01 Return.
N $D3EF Room #N$0A.
@ $D3EF label=Set_Up_Room_Ten
  $D3EF,$08 Write #N$01 to *#R$E7D7 and *#R$E7D8.
  $D3F7,$08 Write #N$A0 to *#R$E7D9 and *#R$E7DA.
  $D3FF,$05 Write #N$02 to *#R$E7DB.
  $D404,$05 Write #N$13 to *#R$E7AE.
  $D409,$05 Write #N$0B to *#R$E7AF.
  $D40E,$05 Write #N$07 to *#R$E7B0.
  $D413,$05 Write #N$14 to *#R$E7B1.
  $D418,$05 Write #N$28 to *#R$E7B2.
  $D41D,$01 Return.
N $D41E Room #N$0B.
@ $D41E label=Set_Up_Room_Eleven
  $D41E,$05 Write #N$00 to *#R$E7CC.
  $D423,$08 Write #N$0C to *#R$E7C8 and *#R$E7CB.
  $D42B,$05 Write #N$4B to *#R$E7C9.
  $D430,$08 Write #N$0A to *#R$E7CA and *#R$E7D1.
  $D438,$05 Write #N$07 to *#R$E7D2.
  $D43D,$08 Write #N$03 to *#R$E7D3 and *#R$E7B4.
  $D445,$05 Write #N$01 to *#R$E7D4.
  $D44A,$05 Write #N$14 to *#R$E7B3.
  $D44F,$05 Write #N$06 to *#R$E7B5.
  $D454,$08 Write #N$1C to *#R$E7B6 and *#R$E7B7.
  $D45C,$01 Return.
N $D45D Room #N$0C.
@ $D45D label=Set_Up_Room_Twelve
  $D45D,$05 Write #N$00 to *#R$E7CC.
  $D462,$05 Write #N$80 to *#R$E7C8.
  $D467,$05 Write #N$BE to *#R$E7C9.
  $D46C,$05 Write #N$05 to *#R$E7CA.
  $D471,$08 Write #N$07 to *#R$E7CB and *#R$E7D2.
  $D479,$05 Write #N$19 to *#R$E7D1.
  $D47E,$05 Write #N$03 to *#R$E7D3.
  $D483,$05 Write #N$01 to *#R$E7D4.
  $D488,$08 Write #N$08 to *#R$E7AE and *#R$E7B0.
  $D490,$05 Write #N$0B to *#R$E7AF.
  $D495,$05 Write #N$12 to *#R$E7B1.
  $D49A,$06 Copy *#SKOOLKID$5C09(REPDEL) to *#R$E7B2.
  $D4A0,$01 Return.
N $D4A1 Room #N$0E.
@ $D4A1 label=Set_Up_Room_Fourteen
  $D4A1,$08 Write #N$02 to *#R$9245 and *#R$922C.
  $D4A9,$05 Write #N$50 to *#R$922A.
  $D4AE,$08 Write #N$64 to *#R$922B and *#R$E80F.
  $D4B6,$05 Write #N$14 to *#R$E7AE.
  $D4BB,$05 Write #N$08 to *#R$E7AF.
  $D4C0,$05 Write #N$07 to *#R$E7B0.
  $D4C5,$08 Write #N$16 to *#R$E7B1 and *#R$E7B2.
  $D4CD,$05 Write #N$42 to *#R$E80E.
  $D4D2,$03 Call #R$A8C3.
  $D4D5,$01 Return.
N $D4D6 Room #N$10.
@ $D4D6 label=Set_Up_Room_Sixteen
  $D4D6,$08 Write #N$1E to *#R$E7C6 and *#R$E7C7.
  $D4DE,$08 Write #N$01 to *#R$E7DE and *#R$E7DF.
  $D4E6,$08 Write #N$06 to *#R$E7E0 and *#R$E7E1.
  $D4EE,$05 Write #N$08 to *#R$E7E2.
  $D4F3,$05 Write #N$0B to *#R$E7E3.
  $D4F8,$05 Write #N$07 to *#R$851B.
  $D4FD,$05 Write #N$20 to *#R$8227(#N$851C).
  $D502,$01 Return.

u $D503
  $D503,$9C

c $D59F Destroy Target
@ $D59F label=Destroy_Target
D $D59F Flashes the target at the position held at #R$E7B8 through the colours
. from #INK$07 down to #INK($01), with a burst of noise for each colour.
N $D59F These are the last two bytes of a call to #SKOOLKID$0D6B(CLS), which
. this entry point skips.
  $D59F,$02 These instructions do nothing useful here.
  $D5A1,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $D5A6,$06 Copy *#R$EDE7 to *#R$EDE9.
N $D5AC #HTML(#AUDIO0(target-destroyed.wav)(#INCLUDE(TargetDestroyed)))
  $D5AC,$06 Write #N($0007,$04,$04) to *#R$EC2C.
@ $D5B2 label=Destroy_Target_Loop
  $D5B2,$20 Print at row *#R$E7B9, column *#R$E7B8, INK (*#R$EC2C), then the
. string that follows.
B $D5D2,$03 String terminated by a quote mark.
  $D5D5,$22 Print at row *#R$E7B9 plus #N($01), column *#R$E7B8, then the string
. that follows.
B $D5F7,$03 String terminated by a quote mark.
  $D5FA,$0A Finish the print.
  $D604,$21 Loop *#R$EC34 from #N($0001,$04,$04) to #N($0032,$04,$04) in steps
. of #N($0001,$04,$04).
  $D625,$29 Sound the speaker for #N$01 cycles with a pitch delay of a random
. number divided by (#N$0100 plus (*#R$EC34 multiplied by #N$01F4)).
  $D64E,$1F Move *#R$EC34 on by its step and loop back while it hasn't passed
. its limit.
@ $D664 label=Destroy_Target_Noise_Test_Limit
  $D66D,$11 Decrease *#R$EC2C by one.
  $D67E,$10 Jump to #R$D691 if *#R$EC2C is less than or equal to
. #N($0000,$04,$04).
  $D68E,$03 Jump to #R$D5B2.
N $D691 The target has been through all of the colours.
@ $D691 label=Destroy_Target_Return
  $D691,$01 Return.

u $D692
  $D692,$11

c $D6A3 Flash Vertical Beam
@ $D6A3 label=Flash_Vertical_Beam
D $D6A3 Called every time round the main loop while the helicopter is in room
. #N$08 or #N$0B. Counts down *#R$E7B6; while it is #N$07 or less the beam held
. at #R$E7B3 is drawn in that INK, and when it reaches zero the beam is removed
. and the count starts again.
N $D6A3 These are the last two bytes of a call to #SKOOLKID$0D6B(CLS), which
. this entry point skips.
  $D6A3,$02 These instructions do nothing useful here.
  $D6A5,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $D6AA,$06 Copy *#R$EDE7 to *#R$EDE9.
  $D6B0,$1A Decrease *#R$E7B6 by one.
  $D6CA,$13 Jump to #R$D6E0 if *#R$E7B6 is less than or equal to #N$07.
  $D6DD,$03 Jump to #R$D754.
N $D6E0 The count is low enough for the beam to be showing. Its INK is the
. count itself, so it changes colour every time.
@ $D6E0 label=Flash_Vertical_Beam_Visible
  $D6E0,$0A Write #N$9A to *#SKOOLKID$5C36(CHARS)+#N$01.
  $D6EA,$0A Write #N$30 to *#SKOOLKID$5C36(CHARS).
  $D6F4,$09 Write *#R$E7B3 to *#R$EC2C.
  $D6FD,$09 Write *#R$E7B4 to *#R$EC34.
  $D706,$0E Set INK to (*#R$E7B6).
  $D714,$13 Jump to #R$D74B if *#R$E7B6 is non-zero.
  $D727,$06 Write #N($0020,$04,$04) to *#R$ED2C.
  $D72D,$0B Set INK to #INK$07.
  $D738,$03 Call #R$D755.
  $D73B,$0D Write *#R$E7B7 to *#R$E7B6.
  $D748,$03 Jump to #R$D754.
N $D74B The count hasn't reached zero yet, so draw the beam.
@ $D74B label=Flash_Vertical_Beam_Draw
  $D74B,$06 Write #N($0045,$04,$04) to *#R$ED2C.
  $D751,$03 Call #R$D755.
@ $D754 label=Flash_Vertical_Beam_Return
  $D754,$01 Return.

c $D755 Draw Vertical Beam
@ $D755 label=Draw_Vertical_Beam
D $D755 Prints a column of the same character, with a click for each one.
R $D755 EC2C Column
R $D755 EC34 Top row
R $D755 ED2C Character code
N $D755 #HTML(#AUDIO0(vertical-beam.wav)(#INCLUDE(VerticalBeam)))
  $D755,$28 Print at row *#R$EC34, column *#R$EC2C, PAPER #INK($00), character
. *#R$ED2C.
  $D77D,$0B Sound the speaker for #N$01 cycles with a pitch delay of *#R$EC34.
  $D788,$0E Increment *#R$EC34.
  $D796,$21 Jump to #R$D7BA if *#R$EC34 minus *#R$E7B4 is greater than or equal
. to *#R$E7B5.
  $D7B7,$03 Jump to #R$D755.
N $D7BA The whole length of the beam has been drawn.
@ $D7BA label=Draw_Vertical_Beam_Return
  $D7BA,$01 Return.

u $D7BB
  $D7BB,$14

c $D7CF Flash Horizontal Beam
@ $D7CF label=Flash_Horizontal_Beam
D $D7CF Called every time round the main loop while the helicopter is in room
. #N($08), #N($0A), #N$0C or #N$0E. Counts down *#R$E7B1; while it is #N$07 or
. less the beam held at #R$E7AE is drawn in that INK, and when it reaches zero
. the beam is removed and the count starts again.
N $D7CF These are the last two bytes of a call to #SKOOLKID$0D6B(CLS), which
. this entry point skips.
  $D7CF,$02 These instructions do nothing useful here.
  $D7D1,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $D7D6,$06 Copy *#R$EDE7 to *#R$EDE9.
  $D7DC,$1A Decrease *#R$E7B1 by one.
  $D7F6,$13 Jump to #R$D80C if *#R$E7B1 is less than or equal to #N$07.
  $D809,$03 Jump to #R$D880.
N $D80C The count is low enough for the beam to be showing. Its INK is the
. count itself, so it changes colour every time.
@ $D80C label=Flash_Horizontal_Beam_Visible
  $D80C,$0A Write #N$9A to *#SKOOLKID$5C36(CHARS)+#N$01.
  $D816,$0A Write #N$30 to *#SKOOLKID$5C36(CHARS).
  $D820,$09 Write *#R$E7AE to *#R$EC2C.
  $D829,$09 Write *#R$E7AF to *#R$EC34.
  $D832,$0E Set INK to (*#R$E7B1).
  $D840,$13 Jump to #R$D877 if *#R$E7B1 is non-zero.
  $D853,$06 Write #N($0020,$04,$04) to *#R$ED2C.
  $D859,$0B Set INK to #INK$07.
  $D864,$03 Call #R$D881.
  $D867,$0D Write *#R$E7B2 to *#R$E7B1.
  $D874,$03 Jump to #R$D880.
N $D877 The count hasn't reached zero yet, so draw the beam.
@ $D877 label=Flash_Horizontal_Beam_Draw
  $D877,$06 Write #N($0044,$04,$04) to *#R$ED2C.
  $D87D,$03 Call #R$D881.
@ $D880 label=Flash_Horizontal_Beam_Return
  $D880,$01 Return.

c $D881 Draw Horizontal Beam
@ $D881 label=Draw_Horizontal_Beam
D $D881 Prints a row of the same character, with a click for each one.
R $D881 EC2C Left column
R $D881 EC34 Row
R $D881 ED2C Character code
N $D881 #HTML(#AUDIO0(horizontal-beam.wav)(#INCLUDE(HorizontalBeam)))
  $D881,$28 Print at row *#R$EC34, column *#R$EC2C, PAPER #INK($00), character
. *#R$ED2C.
  $D8A9,$0B Sound the speaker for #N$01 cycles with a pitch delay of *#R$EC2C.
  $D8B4,$0E Increment *#R$EC2C.
  $D8C2,$21 Jump to #R$D8E6 if *#R$EC2C minus *#R$E7AE is greater than or equal
. to *#R$E7B0.
  $D8E3,$03 Jump to #R$D881.
N $D8E6 The whole length of the beam has been drawn.
@ $D8E6 label=Draw_Horizontal_Beam_Return
  $D8E6,$01 Return.

u $D8E7
  $D8E7,$1E

c $D905 Flash Lights
@ $D905 label=Flash_Lights
D $D905 Called every time round the main loop while the helicopter is in room
. #N$07 or #N$10. Colours the two squares held at #R$E7E0 with the INK at
. *#R$E7DE, which counts up to #INK$07 and back down to #INK$01.
N $D905 These are the last two bytes of a call to #SKOOLKID$0D6B(CLS), which
. this entry point skips.
  $D905,$02 These instructions do nothing useful here.
  $D907,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $D90C,$06 Copy *#R$EDE7 to *#R$EDE9.
  $D912,$2D Write *#R$E7DE to *(#N$5800 (attribute buffer) plus (*#R$E7E0 plus
. (*#R$E7E1 multiplied by #N$20))).
  $D93F,$2D Write *#R$E7DE to *(#N$5800 (attribute buffer) plus (*#R$E7E2 plus
. (*#R$E7E3 multiplied by #N$20))).
  $D96C,$13 Jump to #R$D9B6 if *#R$E7DF is not equal to #N$01.
  $D97F,$17 Increment *#R$E7DE.
  $D996,$13 Jump to #R$D9B6 if *#R$E7DE is not equal to #N$07.
  $D9A9,$0A Write #N$02 to *#R$E7DF.
  $D9B3,$03 Jump to #R$DA00.
N $D9B6 The lights haven't just reached #INK($07), so see whether they are
. counting down.
@ $D9B6 label=Flash_Lights_Test_Down
  $D9B6,$13 Jump to #R$DA00 if *#R$E7DF is not equal to #N$02.
  $D9C9,$1A Decrease *#R$E7DE by one.
  $D9E3,$13 Jump to #R$DA00 if *#R$E7DE is not equal to #N$01.
  $D9F6,$0A Write #N$01 to *#R$E7DF.
@ $DA00 label=Flash_Lights_Return
  $DA00,$01 Return.

u $DA01
  $DA01,$12

c $DA13 Move Missiles
@ $DA13 label=Move_Missiles
D $DA13 Moves the two missiles held at #R$E815, and fires a new one when the
. fire button is pressed.
N $DA13 Each missile has four bytes: its column and row (#N$FF in the column
. if it isn't in flight), and the distance it moves across and down each
. time, plus two.
N $DA13 This is the last byte of a call to #SKOOLKID$0D6B(CLS), which this entry
. point skips.
  $DA13,$01 This instruction does nothing useful here.
  $DA14,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $DA19,$06 Copy *#R$EDE7 to *#R$EDE9.
  $DA1F,$06 Write #N($0000,$04,$04) to *#R$ED54.
  $DA25,$13 Jump to #R$DA4E if *#R$E7FB is not equal to #N$02.
  $DA38,$13 Jump to #R$DA4E if *#R$E814 is not equal to #N$01.
  $DA4B,$03 Jump to #R$DD6C.
N $DA4E Move each missile in turn.
@ $DA4E label=Move_Missiles_Start
  $DA4E,$0D Write *#R$E7FB to *#R$E814.
  $DA5B,$06 Write #N($0000,$04,$04) to *#R$ED34.
@ $DA61 label=Move_Missiles_Loop
  $DA61,$1B Jump to #R$DA7F if *(#R$E815 plus *#R$ED34) is not equal to #N$FF.
  $DA7C,$03 Jump to #R$DC97.
N $DA7F This missile is in flight. If it has only just been fired then there
. is no old one to remove.
@ $DA7F label=Move_Missiles_In_Flight
  $DA7F,$03 Call #R$DF85.
  $DA82,$11 Write *(#R$E815 plus *#R$ED34) to *#R$EDA4.
  $DA93,$11 Write *(#R$E816 plus *#R$ED34) to *#R$EDAC.
  $DAA4,$10 Jump to #R$DAB7 if *#R$ED2C is not equal to *#R$ED34.
  $DAB4,$03 Jump to #R$DC32.
N $DAB7 Remove the missile from its old position, and work out the new one.
@ $DAB7 label=Move_Missiles_Erase
  $DAB7,$39 Print at row *#R$EDAC, column *#R$EDA4, OVER ON, INK #INK($07),
. character #N$21 plus *#R$E81D.
  $DAF0,$11 Write *(#R$E817 plus *#R$ED34) to *#R$ED3C.
  $DB01,$11 Write *(#R$E818 plus *#R$ED34) to *#R$ED44.
  $DB12,$19 Write (*#R$EDA4 plus *#R$ED3C) minus #N($0002,$04,$04) to *#R$EDA4.
  $DB2B,$19 Write (*#R$EDAC plus *#R$ED44) minus #N($0002,$04,$04) to *#R$EDAC.
  $DB44,$10 Jump to #R$DB57 if *#R$EDA4 is greater than or equal to
. #N($0001,$04,$04).
  $DB54,$03 Jump to #R$DD4C.
N $DB57 The missile hasn't gone off the left edge, so check the right.
@ $DB57 label=Move_Missiles_Test_Right
  $DB57,$10 Jump to #R$DB6A if *#R$EDA4 is less than or equal to
. #N($001E,$04,$04).
  $DB67,$03 Jump to #R$DD4C.
N $DB6A It hasn't gone off the right edge either, so check the top.
@ $DB6A label=Move_Missiles_Test_Top
  $DB6A,$10 Jump to #R$DB7D if *#R$EDAC is greater than or equal to
. #N($0001,$04,$04).
  $DB7A,$03 Jump to #R$DD4C.
N $DB7D It hasn't gone off the top, so check the bottom.
@ $DB7D label=Move_Missiles_Test_Bottom
  $DB7D,$10 Jump to #R$DB90 if *#R$EDAC is less than or equal to
. #N($000F,$04,$04).
  $DB8D,$03 Jump to #R$DD4C.
N $DB90 Check what is in the new position.
@ $DB90 label=Move_Missiles_Test
  $DB90,$06 Write #N($0001,$04,$04) to *#R$ED54.
  $DB96,$0A Write #N$00 to *#SKOOLKID$5C36(CHARS).
  $DBA0,$0A Write #N$3C to *#SKOOLKID$5C36(CHARS)+#N$01.
  $DBAA,$0E Write the attribute at row *#R$EDAC, column *#R$EDA4 to *#R$ED3C.
  $DBB8,$10 Jump to #R$DBCB if *#R$ED3C is not equal to #N($0007,$04,$04).
  $DBC8,$03 Jump to #R$DC11.
N $DBCB There is something in the way. Anything without a bright colour just
. stops the missile.
@ $DBCB label=Move_Missiles_Test_Bright
  $DBCB,$10 Jump to #R$DBDE if *#R$ED3C is greater than or equal to
. #N($0041,$04,$04).
  $DBDB,$03 Jump to #R$DD4C.
N $DBDE Two colours are used for walls which can be destroyed. Check for the
. first.
@ $DBDE label=Move_Missiles_Test_Wall
  $DBDE,$10 Jump to #R$DBF1 if *#R$ED3C is not equal to #N($0049,$04,$04).
  $DBEE,$03 Jump to #R$DCE9.
N $DBF1 Check for the second colour.
@ $DBF1 label=Move_Missiles_Test_Other_Wall
  $DBF1,$10 Jump to #R$DC04 if *#R$ED3C is not equal to #N($004D,$04,$04).
  $DC01,$03 Jump to #R$DCE9.
N $DC04 Anything else which is bright is a target, so record the hit.
@ $DC04 label=Move_Missiles_Hit_Target
  $DC04,$0A Write #N$01 to *#R$E7F4.
  $DC0E,$03 Jump to #R$DD4C.
N $DC11 The colour is the same as empty space, so check that there really is a
. space here.
@ $DC11 label=Move_Missiles_Test_Space
  $DC11,$18 Jump to #R$DC2F if the character at row *#R$EDAC, column *#R$EDA4 is
. not equal to #N$20.
  $DC29,$03 Call #R$DF85.
  $DC2C,$03 Jump to #R$DC32.
N $DC2F There is something here after all, so the missile is stopped.
@ $DC2F label=Move_Missiles_Not_Empty
  $DC2F,$03 Jump to #R$DD4C.
N $DC32 Draw the missile in its new position.
@ $DC32 label=Move_Missiles_Draw
  $DC32,$41 Print at row *#R$EDAC, column *#R$EDA4, OVER ON, INK #INK($05),
. BRIGHT ON, character #N$21 plus *#R$E7FC.
  $DC73,$12 Write *#R$EDA4 to *(#R$E815 plus *#R$ED34).
  $DC85,$12 Write *#R$EDAC to *(#R$E816 plus *#R$ED34).
@ $DC97 label=Move_Missiles_Next
  $DC97,$0E Increase *#R$ED34 by #N($0004,$04,$04).
  $DCA5,$10 Jump to #R$DCB8 if *#R$ED34 is not equal to #N($0004,$04,$04).
  $DCB5,$03 Jump to #R$DA61.
N $DCB8 Both missiles have been dealt with. Make a sound if either of them
. moved.
@ $DCB8 label=Move_Missiles_Sound
  $DCB8,$10 Jump to #R$DCDB if *#R$ED54 is not equal to #N($0001,$04,$04).
N $DCC8 #HTML(#AUDIO0(missile-move.wav)(#INCLUDE(MissileMove)))
  $DCC8,$13 Sound the speaker for *#R$EDA4 plus *#R$EDAC cycles with a pitch
. delay of #N$01.
N $DCDB If neither missile moved there is no sound, so that case joins here.
N $DCDB Keep the frame which was drawn, so the same one can be used to remove
. the missiles next time.
@ $DCDB label=Move_Missiles_Store_Frame
  $DCDB,$0D Write *#R$E7FC to *#R$E81D.
  $DCE8,$01 Return.
N $DCE9 The missile has hit a wall that can be destroyed, so remove it with
. a rising tone.
@ $DCE9 label=Move_Missiles_Destroy_Wall
  $DCE9,$22 Print at row *#R$EDAC, column *#R$EDA4, PAPER #INK($00), INK
. #INK($07), then the string that follows.
B $DD0B,$02 String terminated by a quote mark.
  $DD0D,$0A Finish the print.
N $DD17 #HTML(#AUDIO0(wall-destroyed.wav)(#INCLUDE(WallDestroyed)))
  $DD17,$06 Write #N($0096,$04,$04) to *#R$EC34.
N $DD1D This loop plays one short click at a time, with each one higher than
. the last.
@ $DD1D label=Move_Missiles_Destroy_Tone
  $DD1D,$0B Sound the speaker for #N$01 cycles with a pitch delay of *#R$EC34.
  $DD28,$11 Decrease *#R$EC34 by #N($0006,$04,$04).
  $DD39,$10 Jump to #R$DD4C if *#R$EC34 is less than or equal to
. #N($0000,$04,$04).
  $DD49,$03 Jump to #R$DD1D.
N $DD4C The missile has hit something, or gone off the screen, so remove it.
N $DD4C #HTML(#AUDIO0(missile-explode.wav)(#INCLUDE(MissileExplode)))
@ $DD4C label=Move_Missiles_Explode
  $DD4C,$0B Sound the speaker for #N$0A cycles with a pitch delay of #N$C8.
  $DD57,$12 Write #N$FF to *(#R$E815 plus *#R$ED34).
  $DD69,$03 Jump to #R$DC97.
N $DD6C Fire a new missile, if there is one free, from in front of the
. helicopter.
@ $DD6C label=Move_Missiles_Fire
  $DD6C,$06 Write #N($0000,$04,$04) to *#R$ED34.
  $DD72,$13 Jump to #R$DD8B if *#R$E815 is greater than or equal to #N$FF.
  $DD85,$06 Write #N($0004,$04,$04) to *#R$ED34.
N $DD8B The first missile is used if it is free, and otherwise the second.
N $DD8B The helicopter can't fire while it is turning, so check for that next.
@ $DD8B label=Move_Missiles_Fire_Test
  $DD8B,$13 Jump to #R$DDA1 if *#R$E7FF is less than or equal to #N$03.
  $DD9E,$03 Jump to #R$DA4E.
N $DDA1 The helicopter isn't turning, so it can fire if the chosen missile is
. free.
@ $DDA1 label=Move_Missiles_Fire_Test_Free
  $DDA1,$1B Jump to #R$DDBF if *(#R$E815 plus *#R$ED34) is greater than or equal
. to #N$FF.
  $DDBC,$03 Jump to #R$DA4E.
N $DDBF Convert the position of the helicopter into a row and column for the
. missile.
@ $DDBF label=Move_Missiles_Fire_Position
  $DDBF,$15 Write *#R$9211 divided by #N($0008,$04,$04) to *#R$EDA4.
  $DDD4,$14 Write #N($00AF,$04,$04) minus *#R$9212 to *#R$ED2C.
  $DDE8,$10 Write *#R$ED2C divided by #N($0008,$04,$04) to *#R$EDAC.
  $DDF8,$11 Decrease *#R$EDA4 by one.
  $DE09,$0E Increment *#R$EDAC.
  $DE17,$12 Write #N$02 to *(#R$E818 plus *#R$ED34).
  $DE29,$12 Write #N$02 to *(#R$E817 plus *#R$ED34).
  $DE3B,$13 Jump to #R$DE7F if *#R$E7FF is not equal to #N$02.
  $DE4E,$12 Write #N$03 to *(#R$E818 plus *#R$ED34).
  $DE60,$0E Increase *#R$EDA4 by #N($0002,$04,$04).
  $DE6E,$0E Increment *#R$EDAC.
  $DE7C,$03 Jump to #R$DF40.
N $DE7F The helicopter isn't facing the screen, so the missile goes left or
. right.
@ $DE7F label=Move_Missiles_Fire_Across
  $DE7F,$12 Write #N$01 to *(#R$E817 plus *#R$ED34).
  $DE91,$13 Jump to #R$DEC4 if *#R$E7FF is not equal to #N$03.
  $DEA4,$0E Increase *#R$EDA4 by #N($0006,$04,$04).
  $DEB2,$12 Write #N$03 to *(#R$E817 plus *#R$ED34).
N $DEC4 The missile is set to go left or right, to match the way the
. helicopter is facing.
N $DEC4 If the helicopter is hovering, and isn't climbing or diving, make the
. missile go up as well.
@ $DEC4 label=Move_Missiles_Fire_Up
  $DEC4,$13 Jump to #R$DF0D if *#R$E7FE is not equal to #N$01.
  $DED7,$13 Jump to #R$DF0D if *#R$E7FA is not equal to #N$03.
  $DEEA,$12 Write #N$01 to *(#R$E818 plus *#R$ED34).
  $DEFC,$11 Decrease *#R$EDAC by one.
N $DF0D The missile isn't going up, or that has already been set.
N $DF0D If the helicopter is flying left or right, make the missile go down as
. well.
@ $DF0D label=Move_Missiles_Fire_Down
  $DF0D,$13 Jump to #R$DF40 if *#R$E7F9 is greater than or equal to #N$07.
  $DF20,$12 Write #N$03 to *(#R$E818 plus *#R$ED34).
  $DF32,$0E Increment *#R$EDAC.
N $DF40 The direction and the start position of the missile are set, whichever
. way the helicopter is facing.
N $DF40 Only launch it if there is empty space in front of the helicopter.
@ $DF40 label=Move_Missiles_Fire_Launch
  $DF40,$18 Jump to #R$DF85 if the attribute at row *#R$EDAC, column *#R$EDA4 is
. not equal to #N$07.
  $DF58,$12 Write *#R$EDA4 to *(#R$E815 plus *#R$ED34).
  $DF6A,$12 Write *#R$EDAC to *(#R$E816 plus *#R$ED34).
  $DF7C,$06 Write *#R$ED34 to *#R$ED2C.
  $DF82,$03 Jump to #R$DA4E.

c $DF85 Set Missile Font
@ $DF85 label=Set_Missile_Font
D $DF85 Points *#SKOOLKID$5C36(CHARS) #N$0108 bytes before #R$FE3A, so
. characters #N$21 and #N$22 are the missile.
  $DF85,$0A Write #N$32 to *#SKOOLKID$5C36(CHARS).
  $DF8F,$0A Write #N$FD to *#SKOOLKID$5C36(CHARS)+#N$01.
  $DF99,$01 Return.

u $DF9A
  $DF9A,$0F

c $DFA9 Move Helicopter
@ $DFA9 label=Move_Helicopter
D $DFA9 Reads the controls, then moves the helicopter and picks the frame to
. show for the way it is facing, turning and tilting. Finally the helicopter is
. drawn by #R$8CA0, and if it touched anything other than the landing pad
. *#R$E7A5 is set to show that it has crashed.
N $DFA9 #TABLE(default,centre,centre)
. { =h *#R$E7FF | =h Facing }
. { #N$01 | Left }
. { #N$02 | Facing the screen }
. { #N$03 | Right }
. { #N$04 | Turning between left and the screen }
. { #N$05 | Turning between right and the screen }
. TABLE#
N $DFA9 These are the last two bytes of a call to #SKOOLKID$0D6B(CLS), which
. this entry point skips.
  $DFA9,$02 These instructions do nothing useful here.
  $DFAB,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $DFB0,$06 Copy *#R$EDE7 to *#R$EDE9.
  $DFB6,$07 Set the border colour to #INK$00.
  $DFBD,$13 Jump to #R$DFD3 if *#R$E7FF is less than or equal to #N$03.
  $DFD0,$03 Jump to #R$E4DC.
N $DFD3 Read the controls, and animate the rotor.
@ $DFD3 label=Move_Helicopter_Controls
  $DFD3,$03 Call #R$E4C5.
  $DFD6,$17 Increment *#R$E7FC.
  $DFED,$13 Jump to #R$E00A if *#R$E7FC is not equal to #N$02.
  $E000,$0A Write #N$00 to *#R$E7FC.
N $E00A The rotor frame is now #N$00 or #N($01), whether or not it had to
. start again.
N $E00A Check for up and down.
@ $E00A label=Move_Helicopter_Vertical
  $E00A,$13 Jump to #R$E020 if *#R$E7FA is greater than or equal to #N$03.
  $E01D,$03 Jump to #R$E5BD.
N $E020 Check for left and right.
@ $E020 label=Move_Helicopter_Horizontal
  $E020,$13 Jump to #R$E036 if *#R$E7F9 is not equal to #N$07.
  $E033,$03 Jump to #R$E2CF.
N $E036 Left or right is being pressed, so find out which.
@ $E036 label=Move_Helicopter_Across
  $E036,$0A Write #N$00 to *#R$E7FE.
  $E040,$09 Write *#R$E7F9 to *#R$ED34.
  $E049,$10 Jump to #R$E05C if *#R$ED34 is not equal to #N($0002,$04,$04).
  $E059,$03 Jump to #R$E18A.
N $E05C Move left.
@ $E05C label=Move_Helicopter_Left
  $E05C,$13 Jump to #R$E072 if *#R$E7FF is not equal to #N$01.
  $E06F,$03 Jump to #R$E0D1.
N $E072 The helicopter isn't facing left yet, so it needs to turn first.
@ $E072 label=Move_Helicopter_Left_Test_Turn
  $E072,$0A Write #N$01 to *#R$E7FD.
  $E07C,$13 Jump to #R$E0B0 if *#R$E7FF is not equal to #N$03.
  $E08F,$0A Write #N$05 to *#R$E7FF.
  $E099,$0A Write #N$38 to *#R$920D.
  $E0A3,$0A Write #N$F9 to *#R$920E.
  $E0AD,$03 Jump to #R$E445.
N $E0B0 It is facing the screen, so start the second half of the turn to the
. left.
@ $E0B0 label=Move_Helicopter_Turn_Left
  $E0B0,$0A Write #N$04 to *#R$E7FF.
  $E0BA,$0A Write #N$38 to *#R$920D.
  $E0C4,$0A Write #N$F7 to *#R$920E.
  $E0CE,$03 Jump to #R$E445.
N $E0D1 The helicopter is already facing left. Show one extra frame if it has
. only just finished turning.
@ $E0D1 label=Move_Helicopter_Left_Moving
  $E0D1,$13 Jump to #R$E105 if *#R$E801 is not equal to #N$01.
  $E0E4,$0A Write #N$00 to *#R$E801.
  $E0EE,$0A Write #N$78 to *#R$920D.
  $E0F8,$0A Write #N$F6 to *#R$920E.
  $E102,$03 Jump to #R$E445.
N $E105 Fly left, choosing the frame which matches the rotor.
@ $E105 label=Move_Helicopter_Left_Fly
  $E105,$0A Write #N$F8 to *#R$920D.
  $E10F,$0A Write #N$F5 to *#R$920E.
  $E119,$13 Jump to #R$E140 if *#R$E7FC is not equal to #N$01.
  $E12C,$0A Write #N$38 to *#R$920D.
  $E136,$0A Write #N$F6 to *#R$920E.
N $E140 The frame has been chosen to match the rotor.
N $E140 Move left, building up speed until it reaches #N$04.
@ $E140 label=Move_Helicopter_Left_Speed
  $E140,$1D Decrease *#R$9211 by *#R$E7FD.
  $E15D,$13 Jump to #R$E187 if *#R$E7FD is greater than or equal to #N$04.
  $E170,$17 Increment *#R$E7FD.
@ $E187 label=Move_Helicopter_Left_Done
  $E187,$03 Jump to #R$E445.
N $E18A Move right.
@ $E18A label=Move_Helicopter_Right
  $E18A,$13 Jump to #R$E1A0 if *#R$E7FF is not equal to #N$03.
  $E19D,$03 Jump to #R$E219.
N $E1A0 The helicopter isn't facing right yet, so it needs to turn first.
@ $E1A0 label=Move_Helicopter_Right_Test_Turn
  $E1A0,$0A Write #N$01 to *#R$E7FD.
  $E1AA,$13 Jump to #R$E1DE if *#R$E7FF is not equal to #N$01.
  $E1BD,$0A Write #N$04 to *#R$E7FF.
  $E1C7,$0A Write #N$38 to *#R$920D.
  $E1D1,$0A Write #N$F7 to *#R$920E.
  $E1DB,$03 Jump to #R$E445.
N $E1DE It is facing the screen, so start the second half of the turn to the
. right.
@ $E1DE label=Move_Helicopter_Turn_Right
  $E1DE,$1A Decrease *#R$9211 by #N$0A.
  $E1F8,$0A Write #N$05 to *#R$E7FF.
  $E202,$0A Write #N$38 to *#R$920D.
  $E20C,$0A Write #N$F9 to *#R$920E.
  $E216,$03 Jump to #R$E445.
N $E219 The helicopter is already facing right. Show one extra frame if it has
. only just finished turning.
@ $E219 label=Move_Helicopter_Right_Moving
  $E219,$13 Jump to #R$E24D if *#R$E801 is not equal to #N$01.
  $E22C,$0A Write #N$00 to *#R$E801.
  $E236,$0A Write #N$F8 to *#R$920D.
  $E240,$0A Write #N$F8 to *#R$920E.
  $E24A,$03 Jump to #R$E445.
N $E24D Fly right, choosing the frame which matches the rotor.
@ $E24D label=Move_Helicopter_Right_Fly
  $E24D,$0A Write #N$78 to *#R$920D.
  $E257,$0A Write #N$F8 to *#R$920E.
  $E261,$13 Jump to #R$E288 if *#R$E7FC is not equal to #N$01.
  $E274,$0A Write #N$B8 to *#R$920D.
  $E27E,$0A Write #N$F8 to *#R$920E.
N $E288 The frame has been chosen to match the rotor.
N $E288 Move right, building up speed until it reaches #N$04.
@ $E288 label=Move_Helicopter_Right_Speed
  $E288,$1A Increase *#R$9211 by *#R$E7FD.
  $E2A2,$13 Jump to #R$E2CC if *#R$E7FD is greater than or equal to #N$04.
  $E2B5,$17 Increment *#R$E7FD.
@ $E2CC label=Move_Helicopter_Right_Done
  $E2CC,$03 Jump to #R$E445.
N $E2CF No left or right, so slow down and let the helicopter sink.
@ $E2CF label=Move_Helicopter_Hover
  $E2CF,$0A Write #N$01 to *#R$E7FD.
  $E2D9,$13 Jump to #R$E300 if *#R$E7FF is not equal to #N$02.
  $E2EC,$0A Write #N$B8 to *#R$920D.
  $E2F6,$0A Write #N$F6 to *#R$920E.
N $E300 If the helicopter is facing the screen its frame has been set. The
. others are set below.
N $E300 Check whether it was already hovering last time.
@ $E300 label=Move_Helicopter_Hover_Test_Sink
  $E300,$13 Jump to #R$E316 if *#R$E7FE is less than or equal to #N$00.
  $E313,$03 Jump to #R$E371.
N $E316 The helicopter has only just stopped moving, so level it out before it
. starts to sink.
@ $E316 label=Move_Helicopter_Hover_Level
  $E316,$0A Write #N$01 to *#R$E7FE.
  $E320,$13 Jump to #R$E347 if *#R$E7FF is not equal to #N$01.
  $E333,$0A Write #N$78 to *#R$920D.
  $E33D,$0A Write #N$F5 to *#R$920E.
N $E347 The helicopter isn't facing left, or its frame has been set.
N $E347 If it is facing right, set the level frame for that instead.
@ $E347 label=Move_Helicopter_Hover_Level_Right
  $E347,$13 Jump to #R$E36E if *#R$E7FF is not equal to #N$03.
  $E35A,$0A Write #N$F8 to *#R$920D.
  $E364,$0A Write #N$F7 to *#R$920E.
@ $E36E label=Move_Helicopter_Hover_Done
  $E36E,$03 Jump to #R$E3D9.
N $E371 The helicopter was already hovering, so choose the frame for the way
. it is facing and let it sink.
@ $E371 label=Move_Helicopter_Sink
  $E371,$13 Jump to #R$E398 if *#R$E7FF is not equal to #N$01.
  $E384,$0A Write #N$78 to *#R$920D.
  $E38E,$0A Write #N$F7 to *#R$920E.
N $E398 The helicopter isn't facing left, or its frame has been set.
N $E398 If it is facing right, set the hovering frame for that instead.
@ $E398 label=Move_Helicopter_Sink_Right
  $E398,$13 Jump to #R$E3BF if *#R$E7FF is not equal to #N$03.
  $E3AB,$0A Write #N$78 to *#R$920D.
  $E3B5,$0A Write #N$F9 to *#R$920E.
N $E3BF See #POKE(floating_chopper,Floating Chopper).
@ $E3BF label=Move_Helicopter_Fall
  $E3BF,$1A Decrease *#R$9212 by one.
N $E3D9 Move on to the other frame of the rotor every other time.
@ $E3D9 label=Move_Helicopter_Rotor
  $E3D9,$09 Write *#R$920D to *#R$EC34.
  $E3E2,$13 Jump to #R$E43B if *#R$E7FC is not equal to #N$01.
  $E3F5,$0E Increase *#R$EC34 by #N($0040,$04,$04).
  $E403,$10 Jump to #R$E43B if *#R$EC34 is less than or equal to
. #N($00FF,$04,$04).
  $E413,$11 Decrease *#R$EC34 by #N$0100.
  $E424,$17 Increment *#R$920E.
N $E43B The low byte of the graphic address is ready, whether or not the rotor
. frame changed it.
N $E43B Store it, so the right graphic is drawn.
@ $E43B label=Move_Helicopter_Rotor_Store
  $E43B,$0A Write *#R$EC34 to *#R$920D.
N $E445 Keep the helicopter above the landing pad in room #N($01), then draw it
. and check whether it has hit anything.
@ $E445 label=Move_Helicopter_Draw
  $E445,$13 Jump to #R$E46E if *#R$E809 is not equal to #N$01.
  $E458,$13 Jump to #R$E46E if *#R$9212 is greater than or equal to #N$44.
  $E46B,$03 Jump to #R$E471.
N $E46E This is another room, or the helicopter is still above the landing
. pad.
@ $E46E label=Move_Helicopter_Above_Pad
  $E46E,$03 Jump to #R$E47B.
N $E471 The helicopter has reached the landing pad, so hold it there.
@ $E471 label=Move_Helicopter_Land
  $E471,$0A Write #N$43 to *#R$9212.
N $E47B The position of the helicopter is final, whether or not it had to be
. held on the landing pad.
N $E47B Draw it, and check whether it touched anything.
@ $E47B label=Move_Helicopter_Draw_Sprite
  $E47B,$0A Write #N$FF to *#R$91E2.
  $E485,$09 Call #R$8CA0.
  $E48E,$13 Jump to #R$E4A4 if *#R$91E2 is not equal to #N$FF.
  $E4A1,$03 Jump to #R$E4C4.
N $E4A4 The helicopter is touching something, which is only safe if it's the
. landing pad.
@ $E4A4 label=Move_Helicopter_Test_Pad
  $E4A4,$13 Jump to #R$E4BA if *#R$91E2 is not equal to #N$45.
  $E4B7,$03 Jump to #R$E4C4.
N $E4BA It isn't the landing pad, so the helicopter has crashed.
@ $E4BA label=Move_Helicopter_Crash
  $E4BA,$0A Write #N$01 to *#R$E7A5.
@ $E4C4 label=Move_Helicopter_Return
  $E4C4,$01 Return.

c $E4C5 Read Controls
@ $E4C5 label=Read_Controls
D $E4C5 Calls #R$E6DC, then reads the Z to SHIFT half-row of the keyboard
. into *#R$ED2C, though the value isn't used.
  $E4C5,$09 Call #R$E6DC.
  $E4CE,$0D Write the byte read from port #N$FEFE to *#R$ED2C.
  $E4DB,$01 Return.

c $E4DC Turn Helicopter
@ $E4DC label=Turn_Helicopter
D $E4DC Finishes off a turn: continues on from #R$DFA9 when *#R$E7FF is
. #N$04 or #N$05.
  $E4DC,$0A Write #N$01 to *#R$E801.
  $E4E6,$13 Jump to #R$E4FC if *#R$E7FF is not equal to #N$05.
  $E4F9,$03 Jump to #R$E551.
N $E4FC The helicopter is between facing left and facing the screen. The last
. direction pressed decides which way it ends up.
@ $E4FC label=Turn_Helicopter_From_Left
  $E4FC,$13 Jump to #R$E530 if *#R$E800 is not equal to #N$01.
  $E50F,$0A Write #N$01 to *#R$E7FF.
  $E519,$0A Write #N$78 to *#R$920D.
  $E523,$0A Write #N$F5 to *#R$920E.
  $E52D,$03 Jump to #R$E5BA.
N $E530 The last direction was right, so finish by facing the screen.
@ $E530 label=Turn_Helicopter_Left_To_Screen
  $E530,$0A Write #N$02 to *#R$E7FF.
  $E53A,$0A Write #N$B8 to *#R$920D.
  $E544,$0A Write #N$F6 to *#R$920E.
  $E54E,$03 Jump to #R$E5BA.
N $E551 The helicopter is between facing right and facing the screen. The last
. direction pressed decides which way it ends up.
@ $E551 label=Turn_Helicopter_From_Right
  $E551,$13 Jump to #R$E59C if *#R$E800 is not equal to #N$01.
  $E564,$0A Write #N$02 to *#R$E7FF.
  $E56E,$17 Increase *#R$9211 by #N$0A.
  $E585,$0A Write #N$B8 to *#R$920D.
  $E58F,$0A Write #N$F6 to *#R$920E.
  $E599,$03 Jump to #R$E5BA.
N $E59C The last direction was right, so finish by facing right.
@ $E59C label=Turn_Helicopter_Face_Right
  $E59C,$0A Write #N$03 to *#R$E7FF.
  $E5A6,$0A Write #N$F8 to *#R$920D.
  $E5B0,$0A Write #N$F7 to *#R$920E.
@ $E5BA label=Turn_Helicopter_Done
  $E5BA,$03 Jump to #R$E445.

c $E5BD Climb Or Dive
@ $E5BD label=Climb_Or_Dive
D $E5BD Moves the helicopter up or down by two pixel lines, keeping it below
. the top of the top row of rooms, and above the ground in room #N$01.
  $E5BD,$0A Write #N$00 to *#R$E7FE.
  $E5C7,$13 Jump to #R$E5DD if *#R$E7FA is not equal to #N$02.
  $E5DA,$03 Jump to #R$E636.
N $E5DD Go up. In rooms #N$01 to #N($04), which are the top row, there is a
. limit to how high the helicopter can go.
@ $E5DD label=Climb_Or_Dive_Climb
  $E5DD,$13 Jump to #R$E606 if *#R$E86A is greater than or equal to #N$05.
  $E5F0,$13 Jump to #R$E606 if *#R$9212 is less than or equal to #N$8D.
  $E603,$03 Jump to #R$E679.
N $E606 There is room above, so move up.
@ $E606 label=Climb_Or_Dive_Climb_Move
  $E606,$17 Increase *#R$9212 by #N$02.
  $E61D,$13 Jump to #R$E633 if *#R$E7F9 is greater than or equal to #N$07.
  $E630,$03 Jump to #R$E020.
N $E633 Neither left nor right is being pressed, so carry on by hovering.
@ $E633 label=Climb_Or_Dive_Climb_Hover
  $E633,$03 Jump to #R$E2CF.
N $E636 Go down. In room #N($01), there is a limit to how low the helicopter
. can go.
@ $E636 label=Climb_Or_Dive_Dive
  $E636,$13 Jump to #R$E65F if *#R$E86A is not equal to #N$01.
  $E649,$13 Jump to #R$E65F if *#R$9212 is greater than or equal to #N$41.
  $E65C,$03 Jump to #R$E679.
N $E65F There is room below, so move down.
@ $E65F label=Climb_Or_Dive_Dive_Move
  $E65F,$1A Decrease *#R$9212 by #N$02.
@ $E679 label=Climb_Or_Dive_Done
  $E679,$13 Jump to #R$E68F if *#R$E7F9 is greater than or equal to #N$07.
  $E68C,$03 Jump to #R$E020.
N $E68F Neither left nor right is being pressed, so carry on by hovering.
@ $E68F label=Climb_Or_Dive_Hover
  $E68F,$03 Jump to #R$E2CF.

u $E692
  $E692,$09

c $E69B Load Game
@ $E69B label=Load_Game
D $E69B The loader, run by the BASIC program at #R$5CCB. Loads the loading
. screen, the game and the control panel, then starts the game.
  $E69B,$05 Write #COLOUR$00 to *#SKOOLKID$5C8D(ATTR_P).
  $E6A0,$03 Clear the screen using #SKOOLKID$0DAF(CL_ALL).
  $E6A3,$0D Load #N$1B00 bytes to #N$4000 (screen buffer) using
. #SKOOLKID$0556(LD_BYTES).
  $E6B0,$03 Reset the machine if there was a loading error.
N $E6B3 The game loads over the top of this routine while it is running. Both
. copies are the same up to #R$E69B(#N$E6CF), so the loader carries on in the
. new one. The first copy has no check for an error after the last block.
  $E6B3,$0D Load the game (#N$A23F bytes) to #R$5DC0.
  $E6C0,$03 Reset the machine if there was a loading error.
  $E6C3,$0D Load #N$0100 bytes to #R$5B00.
  $E6D0,$03 Reset the machine if there was a loading error.
  $E6D3,$05 Write #N$02 to *#SKOOLKID$5C6B(DF_SZ).
  $E6D8,$03 Call #R$AD3F.
E $E69B The main program never returns.

u $E6DB
  $E6DB,$01

c $E6DC Read Joystick And Keys
@ $E6DC label=Read_Joystick_And_Keys
D $E6DC Reads the keyboard and a Kempston joystick into the controls at
. #R$E7F9.
. #TABLE(default,centre,centre,centre)
. { =h Key | =h Kempston | =h Control }
. { Z | Left | *#R$E7F9 is #N$01 }
. { X | Right | *#R$E7F9 is #N$02 }
. { Q to T | Up | *#R$E7FA is #N$01 }
. { A to G | Down | *#R$E7FA is #N$02 }
. { C | Fire | *#R$E7FB is #N$02 }
. TABLE#
  $E6DC,$05 Write #N$01 to *#R$E7FB (not firing).
  $E6E1,$05 Write #N$07 to *#R$E7F9 (not moving left or right).
  $E6E6,$02 Set a counter in #REGb.
N $E6E8 Read the Kempston port a few times. Bit 5 is set if there is no
. joystick.
@ $E6E8 label=Read_Joystick_And_Keys_Kempston
  $E6E8,$02 Read from the Kempston joystick.
  $E6EA,$04 Jump to #R$E6F3 if bit 5 is set.
  $E6EE,$02 Decrease the counter by one and loop back to #R$E6E8 until it is
. zero.
  $E6F0,$01 Keep the joystick reading in #REGd.
  $E6F1,$02 Jump to #R$E6F5.
N $E6F3 There is no joystick, so make it look as if nothing is being pressed.
@ $E6F3 label=Read_Joystick_And_Keys_None
  $E6F3,$02 Write #N$00 to #REGd, as there's no joystick.
N $E6F5 #REGd holds the joystick reading, or #N$00 if there isn't one.
N $E6F5 Check for left.
@ $E6F5 label=Read_Joystick_And_Keys_Read
  $E6F5,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FE | SHIFT | Z | X | C | V }
. TABLE#
  $E6FA,$01 Keep the keyboard reading in #REGc.
  $E6FB,$04 Jump to #R$E705 if Z is pressed.
  $E6FF,$04 Jump to #R$E705 if the joystick is pushed left.
  $E703,$02 Jump to #R$E70A.
N $E705 Left is being pressed on the keyboard or the joystick.
@ $E705 label=Read_Joystick_And_Keys_Left
  $E705,$05 Write #N$01 to *#R$E7F9.
N $E70A Left has been dealt with.
N $E70A Check for right.
@ $E70A label=Read_Joystick_And_Keys_Test_Right
  $E70A,$04 Jump to #R$E714 if X is pressed.
  $E70E,$04 Jump to #R$E714 if the joystick is pushed right.
  $E712,$02 Jump to #R$E719.
N $E714 Right is being pressed on the keyboard or the joystick.
@ $E714 label=Read_Joystick_And_Keys_Right
  $E714,$05 Write #N$02 to *#R$E7F9.
N $E719 Left and right have been dealt with.
N $E719 Check for fire.
@ $E719 label=Read_Joystick_And_Keys_Test_Fire
  $E719,$04 Jump to #R$E723 if C is pressed.
  $E71D,$04 Jump to #R$E723 if the joystick fire button is pressed.
  $E721,$02 Jump to #R$E728.
N $E723 Fire is being pressed on the keyboard or the joystick.
@ $E723 label=Read_Joystick_And_Keys_Fire
  $E723,$05 Write #N$02 to *#R$E7FB.
N $E728 Fire has been dealt with.
N $E728 Check for up, starting from neither up nor down being pressed.
@ $E728 label=Read_Joystick_And_Keys_Test_Up
  $E728,$05 Write #N$03 to *#R$E7FA (not moving up or down).
  $E72D,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FB | Q | W | E | R | T }
. TABLE#
  $E732,$02,b$01 Keep all bits except bit 6.
  $E734,$04 Jump to #R$E73E if any of the keys is pressed.
  $E738,$04 Jump to #R$E73E if the joystick is pushed up.
  $E73C,$02 Jump to #R$E743.
N $E73E Up is being pressed on the keyboard or the joystick.
@ $E73E label=Read_Joystick_And_Keys_Up
  $E73E,$05 Write #N$01 to *#R$E7FA.
N $E743 Up has been dealt with.
N $E743 Check for down.
@ $E743 label=Read_Joystick_And_Keys_Test_Down
  $E743,$05 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
  $E748,$02,b$01 Keep all bits except bit 6.
  $E74A,$04 Jump to #R$E754 if any of the keys is pressed.
  $E74E,$04 Jump to #R$E754 if the joystick is pushed down.
  $E752,$02 Jump to #R$E759.
N $E754 Down is being pressed on the keyboard or the joystick.
@ $E754 label=Read_Joystick_And_Keys_Down
  $E754,$05 Write #N$02 to *#R$E7FA.
N $E759 All of the controls have been read.
N $E759 Remember the last direction pressed, as #R$E4DC uses it to finish a
. turn.
@ $E759 label=Read_Joystick_And_Keys_Store
  $E759,$07 Jump to #R$E766 if *#R$E7F9 shows that neither left nor right is
. being pressed.
  $E760,$06 Copy *#R$E7F9 to *#R$E800.
@ $E766 label=Read_Joystick_And_Keys_Return
  $E766,$01 Return.

u $E767
  $E767,$3D

g $E7A4 Helicopter Column
@ $E7A4 label=Helicopter_X
D $E7A4 The pixel column of the helicopter, copied from #R$9200(#N$9211) by
. #R$AD5E.
B $E7A4,$01

g $E7A5 Crash Flag
@ $E7A5 label=Crash_Flag
D $E7A5 Set to #N$01 by #R$DFA9 when the helicopter has crashed.
B $E7A5,$01

u $E7A6
  $E7A6,$08

g $E7AE Horizontal Beam
@ $E7AE label=Horizontal_Beam
D $E7AE The beam flashed by #R$D7CF: its left column, row and length, the
. countdown, and the value the countdown starts again from.
B $E7AE,$05,$01

g $E7B3 Vertical Beam
@ $E7B3 label=Vertical_Beam
D $E7B3 The beam flashed by #R$D6A3: its column, top row and length, the
. countdown, and the value the countdown starts again from.
B $E7B3,$05,$01

g $E7B8 Target Position
@ $E7B8 label=Target_Position
D $E7B8 The column and row of the target flashed by #R$D59F.
B $E7B8,$02,$01

u $E7BA
  $E7BA,$02

g $E7BC Falling Beam
@ $E7BC label=Falling_Beam
D $E7BC Used by #R$D17B: the column of the beam, its state, a delay, and the
. value the delay starts again from.
B $E7BC,$04,$01

g $E7C0 Rising Beam
@ $E7C0 label=Rising_Beam
D $E7C0 Used by #R$CF8C: the column of the beam, its state, a delay, and the
. value the delay starts again from.
B $E7C0,$04,$01

g $E7C4 Room Sixteen Beams
@ $E7C4 label=Room_Sixteen_Beams
D $E7C4 Used by #R$CCB7: the column the beams have reached, the frame, a delay,
. and the value the delay starts again from.
B $E7C4,$04,$01

g $E7C8 Gun
@ $E7C8 label=Gun
D $E7C8 Used by #R$C6F9 for the gun and its bullet.
B $E7C8,$0D,$01

g $E7D5 Helicopter Row
@ $E7D5 label=Helicopter_Y
D $E7D5 The pixel line of the helicopter, up from the bottom of the screen,
. copied from #R$9200(#N$9212) by #R$AD5E.
B $E7D5,$01

g $E7D6 Bullet Flag
@ $E7D6 label=Bullet_Flag
D $E7D6 Used by #R$C6F9.
B $E7D6,$01

g $E7D7 Room Ten
@ $E7D7 label=Room_Ten
D $E7D7 Used by #R$C1E5 to animate the tiles and time the glow.
B $E7D7,$05,$01

u $E7DC
  $E7DC,$02

g $E7DE Lights
@ $E7DE label=Lights
D $E7DE Used by #R$D905: the INK, the direction it is changing in (#N$01 up,
. #N$02 down), and the column and row of each of the two squares.
B $E7DE,$06,$01

u $E7E4
  $E7E4,$02

c $E7E6 Do Nothing
@ $E7E6 label=Do_Nothing
D $E7E6 The room handler used by #R$B6E7 for rooms which have nothing to do.
  $E7E6,$01 Return.

g $E7E7 Lives
@ $E7E7 label=Lives
D $E7E7 The number of lives left.
B $E7E7,$01

u $E7E8
  $E7E8,$0A

g $E7F2 Start Position
@ $E7F2 label=Start_Position
D $E7F2 The column and the pixel line the helicopter starts from in the current
. room, set by #R$B5D3.
B $E7F2,$02,$01

g $E7F4 Target Hit Flag
@ $E7F4 label=Target_Hit_Flag
D $E7F4 Set to #N$01 by #R$DA13 when a missile hits a target.
B $E7F4,$01

u $E7F5
  $E7F5,$01

g $E7F6 Message Colours
@ $E7F6 label=Message_Colours
D $E7F6 The INK for each line printed by #R$E8D7.
B $E7F6,$03,$01

g $E7F9 Control Horizontal
@ $E7F9 label=Control_Horizontal
D $E7F9 Set by #R$E6DC: #N$01 for left, #N$02 for right, or #N$07 for neither.
B $E7F9,$01

g $E7FA Control Vertical
@ $E7FA label=Control_Vertical
D $E7FA Set by #R$E6DC: #N$01 for up, #N$02 for down, or #N$03 for neither.
B $E7FA,$01

g $E7FB Control Fire
@ $E7FB label=Control_Fire
D $E7FB Set by #R$E6DC: #N$02 when fire is pressed, or #N$01 otherwise.
B $E7FB,$01

g $E7FC Rotor Frame
@ $E7FC label=Rotor_Frame
D $E7FC Toggled by #R$DFA9 to animate the rotor; also sets the length of
. the engine sound.
B $E7FC,$01

g $E7FD Helicopter Speed
@ $E7FD label=Helicopter_Speed
D $E7FD The number of pixels the helicopter moves across each time, building up
. to #N$04.
B $E7FD,$01

g $E7FE Hover Flag
@ $E7FE label=Hover_Flag
D $E7FE Used by #R$DFA9 while neither left nor right is pressed.
B $E7FE,$01

g $E7FF Helicopter Facing
@ $E7FF label=Helicopter_Facing
D $E7FF The way the helicopter is facing (see #R$DFA9).
B $E7FF,$01

g $E800 Last Direction
@ $E800 label=Last_Direction
D $E800 The last of left (#N$01) or right (#N$02) to be pressed, set by #R$E6DC.
B $E800,$01

g $E801 Turn Flag
@ $E801 label=Turn_Flag
D $E801 Used by #R$DFA9 while the helicopter is turning.
B $E801,$01

u $E802
  $E802,$06

g $E808 Scroll Direction
@ $E808 label=Scroll_Direction
D $E808 The direction #R$5DC9 scrolls the next room on.
B $E808,$01

g $E809 Room
@ $E809 label=Room
D $E809 The number of the room the helicopter is in.
B $E809,$01

g $E80A Room Fourteen Frame
@ $E80A label=Room_Fourteen_Frame
D $E80A The frame of the second sprite, used by #R$8B03.
B $E80A,$01

g $E80B Room Fourteen Direction
@ $E80B label=Room_Fourteen_Direction_Horizontal
D $E80B The direction the second sprite moves across and up, plus two, used by
. #R$8B03.
B $E80B,$01 Across: #N$01 for left or #N$03 for right.
@ $E80C label=Room_Fourteen_Direction_Vertical
B $E80C,$01 Vertical: #N$01 for down or #N$03 for up.

u $E80D
  $E80D,$01

g $E80E Room Fourteen Box
@ $E80E label=Room_Fourteen_Box
D $E80E The left and top edges of the area the second sprite moves around, used
. by #R$8B03.
B $E80E,$02,$01

g $E810 Start Frame
@ $E810 label=Start_Frame
D $E810 The frame the helicopter starts with in the current room.
W $E810,$02

g $E812 Start Facing
@ $E812 label=Start_Facing
D $E812 The way the helicopter faces at the start of the current room.
B $E812,$01

g $E813 Start Speed
@ $E813 label=Start_Speed
D $E813 The speed of the helicopter at the start of the current room.
B $E813,$01

g $E814 Fire Previous
@ $E814 label=Fire_Previous
D $E814 The last value of #R$E7FB, so that holding fire only fires once.
B $E814,$01

g $E815 Missiles
@ $E815 label=Missiles
D $E815 Two missiles of four bytes each, used by #R$DA13.
N $E815 The first missile.
B $E815,$04,$01
N $E819 The second missile.
@ $E819 label=Missiles_Second
B $E819,$04,$01

g $E81D Missile Frame
@ $E81D label=Missile_Frame
D $E81D The character to draw the missiles with.
B $E81D,$01

u $E81E
  $E81E,$46

g $E864 Room Tile Pointer
@ $E864 label=Room_Tile_Pointer
D $E864 The entry in the room data which #R$602D is printing the tiles from.
W $E864,$02

g $E866 Room Attribute Pointer
@ $E866 label=Room_Attribute_Pointer
D $E866 The entry in the room data which #R$602D is reading the attributes
. from.
W $E866,$02

g $E868 Room Cell Counter
@ $E868 label=Room_Cell_Counter
D $E868 The number of cells #R$602D has done so far, out of #N$0200. Counted
. once for the tiles, then again for the attributes.
W $E868,$02

g $E86A Room Copy
@ $E86A label=Room_Copy
D $E86A A copy of the room number, used by #R$DFA9.
B $E86A,$01

u $E86B
  $E86B,$01

b $E86C Room Table
@ $E86C label=Room_Table
D $E86C The tile set and the address of the data for each room, used by #R$602D.
. The address is held high byte first.
. #TABLE(default,centre,centre)
. { =h Byte | =h Tile Set }
. { #N$01 | #R$9538 }
. { #N$02 | #R$9B30 }
. { Anything else | #R$A128 }
. TABLE#
  $E86C,$04,$01,$01,$02 Room #N$01: #R$61A8.
  $E870,$04,$01,$01,$02 Room #N$02: #R$64B1.
  $E874,$04,$01,$01,$02 Room #N$03: #R$684D.
  $E878,$04,$01,$01,$02 Room #N$04: #R$6B6E.
  $E87C,$04,$01,$01,$02 Room #N$05: #R$6FCD.
  $E880,$04,$01,$01,$02 Room #N$06: #R$6FD6.
  $E884,$04,$01,$01,$02 Room #N$07: #R$7435.
  $E888,$04,$01,$01,$02 Room #N$08: #R$7723.
  $E88C,$04,$01,$01,$02 Room #N$09: #R$7AEC.
  $E890,$04,$01,$01,$02 Room #N$0A: #R$7AF5.
  $E894,$04,$01,$01,$02 Room #N$0B: #R$7DFE.
  $E898,$04,$01,$01,$02 Room #N$0C: #R$8227.
  $E89C,$04,$01,$01,$02 Room #N$0D: #R$8548.
  $E8A0,$04,$01,$01,$02 Room #N$0E: #R$8651.
  $E8A4,$04,$01,$01,$02 Room #N$0F: #R$8852.
  $E8A8,$04,$01,$01,$02 Room #N$10: #R$885B.
  $E8AC,$04,$01,$01,$02 Room #N$11: #R$8AEF.

u $E8B0
  $E8B0,$27

c $E8D7 Print Message
@ $E8D7 label=Print_Message
D $E8D7 Prints a message, using two sets: codes up to #N$5F are characters
. #N$20 to #N$7F of #R$FA32, and higher codes are characters from #R$FD32. Code
. #N$9B moves down to the next line, which is coloured with the next INK from
. #R$E7F6, and #N$FF ends the message.
R $E8D7 EC34 Row
R $E8D7 EC2C Column
R $E8D7 ED34 Address of the message
N $E8D7 These are the last two bytes of a call to #SKOOLKID$0D6B(CLS), which
. this entry point skips.
  $E8D7,$02 These instructions do nothing useful here.
  $E8D9,$05 Open channel #N$02 (the upper screen) using
. #SKOOLKID$1601(CHAN_OPEN).
  $E8DE,$06 Copy *#R$EDE7 to *#R$EDE9.
  $E8E4,$06 Write #N($0000,$04,$04) to *#R$EC3C.
N $E8EA The code comes back here for each new line of the message.
N $E8EA Set the print position and the colour for this line.
@ $E8EA label=Print_Message_Line
  $E8EA,$1E Print at row *#R$EC34 plus *#R$EC3C, column *#R$EC2C.
  $E908,$16 Set INK to (*(#R$E7F6 plus *#R$EC3C)).
@ $E91E label=Print_Message_Loop
  $E91E,$0A Write #N$32 to *#SKOOLKID$5C36(CHARS).
  $E928,$0A Write #N$F9 to *#SKOOLKID$5C36(CHARS)+#N$01.
  $E932,$09 Write the byte at *#R$ED34 to *#R$ED2C.
  $E93B,$10 Jump to #R$E94E if *#R$ED2C is not equal to #N($00FF,$04,$04).
  $E94B,$03 Jump to #R$E9DF.
N $E94E This isn't the end of the message, so check for the code which starts
. a new line.
@ $E94E label=Print_Message_Test_New_Line
  $E94E,$10 Jump to #R$E97D if *#R$ED2C is not equal to #N($009B,$04,$04).
  $E95E,$0E Increment *#R$EC3C.
  $E96C,$0E Increment *#R$ED34.
  $E97A,$03 Jump to #R$E8EA.
N $E97D This is a character to print, so work out which of the two sets it is
. in.
@ $E97D label=Print_Message_Character
  $E97D,$10 Jump to #R$E9B2 if *#R$ED2C is less than or equal to
. #N($005F,$04,$04).
  $E98D,$11 Decrease *#R$ED2C by #N($005F,$04,$04).
  $E99E,$0A Write #N$FC to *#SKOOLKID$5C36(CHARS)+#N$01.
  $E9A8,$0A Write #N$2A to *#SKOOLKID$5C36(CHARS).
N $E9B2 Codes from either set are now in the same range.
N $E9B2 Print the character, then move on to the next code in the message.
@ $E9B2 label=Print_Message_Print
  $E9B2,$1C Print PAPER #INK($00), character *#R$ED2C plus #N$20.
  $E9CE,$0E Increment *#R$ED34.
  $E9DC,$03 Jump to #R$E91E.
N $E9DF The end of the message has been reached, so go back to the ROM font.
@ $E9DF label=Print_Message_Done
  $E9DF,$0A Write #N$00 to *#SKOOLKID$5C36(CHARS).
  $E9E9,$0A Write #N$3C to *#SKOOLKID$5C36(CHARS)+#N$01.
  $E9F3,$01 Return.

u $E9F4
  $E9F4,$6C

g $EA60 Room Buffer
@ $EA60 label=Room_Buffer
D $EA60 #R$602D decodes a room into this buffer: #N$0200 characters, then
. #N$0200 attributes from #R$EC61. Some of the game's variables are kept in the
. same area.
B $EA60,$0194,$10
@ $EBF4 label=Glow_Rows
W $EBF4,$02 The number of rows in a frame of the glow, used by #R$C1E5.
B $EBF6,$06
@ $EBFC label=Call_Result
W $EBFC,$02 Holds the value returned by most of the calls made using #R$F4A9.
B $EBFE,$16,$10
@ $EC14 label=Delay_Counter
W $EC14,$02 The counter for the delay at the end of #R$AD5E.
B $EC16,$16,$10
@ $EC2C label=Parameter_One
W $EC2C,$02 Mostly holds a column or a value passed to a routine.
W $EC2E,$02 When this is a FOR loop counter, its limit.
W $EC30,$02 When this is a FOR loop counter, its step.
W $EC32,$02 When this is a FOR loop counter, the address its loop goes back to.
@ $EC34 label=Parameter_Two
W $EC34,$02 Mostly holds a row or a value passed to a routine.
W $EC36,$02 When this is a FOR loop counter, its limit.
W $EC38,$02 When this is a FOR loop counter, its step.
W $EC3A,$02 When this is a FOR loop counter, the address its loop goes back to.
@ $EC3C label=Parameter_Three
W $EC3C,$02 Mostly a loop counter.
W $EC3E,$02 When this is a FOR loop counter, its limit.
W $EC40,$02 When this is a FOR loop counter, its step.
W $EC42,$02 When this is a FOR loop counter, the address its loop goes back to.
@ $EC44 label=Wall_Colour_Index
W $EC44,$02 The index into #R$E7F9 used by #R$BD93.
B $EC46,$0E
@ $EC54 label=Room_Parameter
W $EC54,$02 The room number passed to #R$B6E7.
B $EC56,$0B,$10
@ $EC61 label=Room_Buffer_Attributes
B $EC61,$03
@ $EC64 label=Glow_Character
W $EC64,$02 The character printed by #R$C685.
B $EC66,$06
@ $EC6C label=Unused_Variable
W $EC6C,$02 Set by #R$C1E5 but never read.
B $EC6E,$16,$10
@ $EC84 label=Glow_Frame_Pointer
W $EC84,$02 Points into #R$94F2.
B $EC86,$06
@ $EC8C label=Room_Handler_Two
W $EC8C,$02 The second handler called by #R$AD5E.
B $EC8E,$06
@ $EC94 label=Room_Handler_One
W $EC94,$02 The first handler called by #R$AD5E.
B $EC96,$0E
@ $ECA4 label=Room_Handler_Three
W $ECA4,$02 The third handler called by #R$AD5E.
B $ECA6,$06
@ $ECAC label=Room_Handler_Four
W $ECAC,$02 Set by #R$B6E7 but never called.
B $ECAE,$06
@ $ECB4 label=High_Score_Copy
W $ECB4,$02 Holds the high score while #R$B3D5 updates it.
B $ECB6,$3E,$10
@ $ECF4 label=Attribute_Run_Colour
W $ECF4,$02 The attribute of a run, used by #R$C0AA.
B $ECF6,$06
@ $ECFC label=Attribute_Run_Length
W $ECFC,$02 The length of a run, used by #R$C0AA. Some of the calls
. made using #R$F4A9 also put their result here.
B $ECFE,$16,$10
@ $ED14 label=Tone_Pitch
W $ED14,$02 The pitch of the tone played by #R$B91E.
B $ED16,$16,$10
@ $ED2C label=Parameter_Four
W $ED2C,$02 Mostly holds a column or an address.
B $ED2E,$06
@ $ED34 label=Parameter_Five
W $ED34,$02 Mostly holds a row or the address of a message.
B $ED36,$06
@ $ED3C label=Parameter_Six
W $ED3C,$02 Used as a pointer and a counter.
B $ED3E,$06
@ $ED44 label=Parameter_Seven
W $ED44,$02 Used by #R$DA13.
B $ED46,$0E
@ $ED54 label=Counter
W $ED54,$02 Used as a counter.
B $ED56,$3E,$10
@ $ED94 label=Score_Copy
W $ED94,$02 Holds the score while #R$B3D5 updates the high score.
B $ED96,$0E
@ $EDA4 label=Missile_Column
W $EDA4,$02 The column of the missile being moved by #R$DA13.
B $EDA6,$06
@ $EDAC label=Missile_Row
W $EDAC,$02 The row of the missile being moved by #R$DA13.
B $EDAE,$35,$10
@ $EDE3 label=Unused_Pointer
W $EDE3,$02 Only used by code which is never called.
B $EDE5,$02
@ $EDE7 label=Data_Pointer_Start
W $EDE7,$02 Copied to #R$EDE9 at the start of many of the routines.
@ $EDE9 label=Data_Pointer
W $EDE9,$02 Set from #R$EDE7 at the start of many of the routines.
B $EDEB,$76,$10

u $EE61
  $EE61,$AF

c $EF10 Negate
@ $EF10 label=Negate
D $EF10 Changes the sign of a number.
R $EF10 HL Number
R $EF10 O:HL The number, negated
  $EF10,$06 Invert every bit of #REGhl.
  $EF16,$01 Add one.
  $EF17,$01 Return.

u $EF18
  $EF18,$47

c $EF5F Multiply Numbers
@ $EF5F label=Multiply_Numbers
D $EF5F Multiplies two numbers together.
R $EF5F DE First number
R $EF5F HL Second number
R $EF5F O:HL The result
  $EF5F,$02 Set a counter in #REGb for the #N$10 bits.
  $EF61,$02 Copy the first number into #REGc and #REGa.
  $EF63,$04 Move the second number into #REGde, and clear the result.
@ $EF67 label=Multiply_Numbers_Loop
  $EF67,$03 Shift the lowest bit out of #REGc and #REGa.
  $EF6A,$02 Jump to #R$EF6D if the bit wasn't set.
  $EF6C,$01 Add the second number to the result.
@ $EF6D label=Multiply_Numbers_Next
  $EF6D,$03 Double the second number.
  $EF70,$02 Decrease the counter by one and loop back to #R$EF67 until it is
. zero.
  $EF72,$01 Return.

c $EF73 Divide Numbers
@ $EF73 label=Divide_Numbers
D $EF73 Divides one number by another.
R $EF73 DE The number to divide
R $EF73 HL The number to divide by
R $EF73 O:HL The result
  $EF73,$01 Swap the numbers over.
  $EF74,$05 Jump to #R$EF7B unless dividing by zero.
  $EF79,$02 Report "Number too big" using #SKOOLKID$0008(ERROR_1).
N $EF7B The number to divide by isn't zero, so it is safe to carry on.
N $EF7B Deal with the signs first, so the division only has to handle positive
. numbers.
@ $EF7B label=Divide_Numbers_Signs
  $EF7B,$03 Call #R$F05E to make both numbers positive, and work out the sign
. of the result.
  $EF7E,$01 Stash the sign on the stack.
  $EF7F,$02 Copy the number to divide into #REGbc.
  $EF81,$04 Start the result at #N($0000,$04,$04), and stash it on the stack.
N $EF85 Double the number to divide by until it is bigger than the number to
. divide, counting the doublings in #REGde.
@ $EF85 label=Divide_Numbers_Scale
  $EF85,$01 Switch #REGde and #REGhl.
  $EF86,$01 Start the count at one.
@ $EF87 label=Divide_Numbers_Scale_Loop
  $EF87,$02 Double the count.
  $EF89,$01 Double the number to divide by.
  $EF8A,$07 Jump to #R$EF87 while it is still not bigger than the number to
. divide.
  $EF91,$01 Switch #REGde and #REGhl.
N $EF92 Work back down, taking away the number to divide by wherever it fits.
@ $EF92 label=Divide_Numbers_Loop
  $EF92,$01 Switch #REGde and #REGhl.
  $EF93,$07 Halve the count.
  $EF9A,$03 Jump to #R$EFB5 if the count is zero.
  $EF9D,$06 Halve the number to divide by.
  $EFA3,$07 Jump to #R$EF92 if it doesn't fit.
  $EFAA,$06 Take it away.
  $EFB0,$03 Add the count to the result.
  $EFB3,$02 Jump to #R$EF92.
N $EFB5 The count has run out, so the result is complete.
@ $EFB5 label=Divide_Numbers_Done
  $EFB5,$02 Restore the result and the sign from the stack.
  $EFB7,$05 Jump to #R$EF10 to negate the result if the sign is negative.
  $EFBC,$01 Return.

u $EFBD
  $EFBD,$A1

c $F05E Make Numbers Positive
@ $F05E label=Make_Numbers_Positive
D $F05E Makes two numbers positive, for #R$EF73.
R $F05E DE First number
R $F05E HL Second number
R $F05E O:B Bit 7 set if just one of the numbers was negative
R $F05E O:DE The second number, made positive
R $F05E O:HL The first number, made positive
  $F05E,$01 Keep the sign of the second number in #REGb.
  $F05F,$05 Call #R$EF10 if the second number is negative.
  $F064,$01 Switch the numbers over.
  $F065,$03 Combine the sign of the first number with #REGb.
  $F068,$05 Jump to #R$EF10 if the first number is negative.
  $F06D,$01 Return.

u $F06E
  $F06E,$0193

c $F201 Compare Numbers
@ $F201 label=Compare_Numbers
D $F201 Compares two numbers.
R $F201 B The comparison (#N$3C for "<", #N$3D for "=" or #N$3E for ">")
R $F201 DE Second number
R $F201 HL First number
R $F201 O:F Carry flag set if the comparison is true
  $F201,$05 Jump to #R$F210 if the comparison is "=".
  $F206,$04 Jump to #R$F216 if the comparison is "<".
  $F20A,$04 Jump to #R$F217 if the comparison is ">".
  $F20E,$02 Report "Nonsense in BASIC" using #SKOOLKID$0008(ERROR_1).
N $F210 The comparison is "=".
@ $F210 label=Compare_Numbers_Equal
  $F210,$04 Return with the carry flag set if the numbers are equal.
  $F214,$01 The numbers aren't equal, so reset the carry flag.
  $F215,$01 Return.
N $F216 This is the same as ">" with the numbers the other way round.
@ $F216 label=Compare_Numbers_Less
  $F216,$01 Switch the numbers over.
N $F217 The comparison is ">", or it was "<" and the numbers have been
. switched over.
@ $F217 label=Compare_Numbers_Greater
  $F217,$04 Return with the carry flag set if the first number is bigger.
  $F21B,$01 The first number isn't bigger, so reset the carry flag.
  $F21C,$01 Return.

u $F21D
  $F21D,$63

c $F280 Print Inline String
@ $F280 label=Print_Inline_String
D $F280 Prints the string which follows the call to this routine, up to a
. quote character, then returns to the code after it.
  $F280,$01 Fetch the address of the string from the stack.
@ $F281 label=Print_Inline_String_Loop
  $F281,$05 Jump to #R$F28C if this is the closing quote.
  $F286,$03 Print the character.
  $F289,$01 Move on to the next character.
  $F28A,$02 Jump to #R$F281.
N $F28C This is the end of the string, so carry on with the code after it.
@ $F28C label=Print_Inline_String_Return
  $F28C,$02 Return to the code after the closing quote.

u $F28E
  $F28E,$0102

c $F390 Find Attribute At Position
@ $F390 label=Find_Attribute_At_Position
D $F390 Finds the attribute of a character square.
R $F390 E Column
R $F390 L Row
R $F390 O:HL The attribute
  $F390,$02 Copy the column into #REGc and the row into #REGb.
  $F392,$03 Find the attribute using #SKOOLKID$2583(S_ATTR_S).
  $F395,$03 Fetch it from the calculator stack using #SKOOLKID$2DD5(FP_TO_A).
  $F398,$03 Copy it into #REGhl.
  $F39B,$01 Return.

c $F39C Test Pixel At Position
@ $F39C label=Test_Pixel_At_Position
D $F39C Tests whether a pixel is set.
R $F39C E Pixel column
R $F39C L Pixel line
R $F39C O:HL #N$01 if the pixel is set, #N$00 otherwise
  $F39C,$02 Copy the column into #REGc and the line into #REGb.
  $F39E,$03 Test the pixel using #SKOOLKID$22CE(POINT_SUB).
  $F3A1,$03 Fetch the result from the calculator stack using
. #SKOOLKID$2DD5(FP_TO_A).
  $F3A4,$03 Copy it into #REGhl.
  $F3A7,$01 Return.

c $F3A8 Read Key
@ $F3A8 label=Read_Key
D $F3A8 Finds which key is being pressed.
R $F3A8 O:HL The character code of the key being pressed, or #N$00 for none
  $F3A8,$03 Scan the keyboard using #SKOOLKID$028E(KEY_SCAN).
  $F3AB,$02 Write #N$00 to #REGc.
  $F3AD,$02 Jump to #R$F3BD if no single key is pressed.
  $F3AF,$03 Test the key using #SKOOLKID$031E(K_TEST).
  $F3B2,$02 Jump to #R$F3BD if it isn't a valid key.
  $F3B4,$05 Decode the key using #SKOOLKID$0333(K_DECODE).
  $F3B9,$03 Copy the code into #REGhl.
  $F3BC,$01 Return.
N $F3BD There is no key to report.
@ $F3BD label=Read_Key_None
  $F3BD,$04 Write #N($0000,$04,$04) to #REGhl.
  $F3C1,$01 Return.

c $F3C2 Find Character At Position
@ $F3C2 label=Find_Character_At_Position
D $F3C2 Finds which character is at a position on the screen.
R $F3C2 E Column
R $F3C2 L Row
R $F3C2 O:HL The character code
  $F3C2,$02 Copy the column into #REGc and the row into #REGb.
  $F3C4,$03 Find the character using #SKOOLKID$2538(S_SCRN_S).
  $F3C7,$03 Fetch the string's parameters using #SKOOLKID$2BF1(STK_FETCH).
  $F3CA,$04 Copy the character code into #REGhl.
  $F3CE,$01 Stash it on the stack.
  $F3CF,$03 Clear the calculator stack using #SKOOLKID$16BF(SET_WORK).
  $F3D2,$01 Restore the character code from the stack.
  $F3D3,$01 Return.

c $F3D4 Make Random Number
@ $F3D4 label=Make_Random_Number
D $F3D4 Makes a random number.
R $F3D4 O:HL The random number (#N($0000,$04,$04) to #N$7FFF)
  $F3D4,$03 Fetch the seed from *#SKOOLKID$5C76(SEED).
  $F3D7,$01 Stash it on the stack.
  $F3D8,$08 Multiply it by #N$0100.
  $F3E0,$01 Restore the seed into #REGbc.
  $F3E1,$06 Add the seed, and #N$29.
  $F3E7,$03 Write the result back to *#SKOOLKID$5C76(SEED).
  $F3EA,$02 Keep it positive.
  $F3EC,$01 Return.

u $F3ED
  $F3ED,$BC

c $F4A9 Call Machine Code
@ $F4A9 label=Call_Machine_Code
D $F4A9 Calls the routine at a given address.
R $F4A9 HL Address to call
R $F4A9 O:HL The value of #REGbc when the routine returns
  $F4A9,$03 Stash #REGde, #REGbc and #REGaf on the stack.
  $F4AC,$02 Copy the address into #REGbc (using the stack).
  $F4AE,$04 Stash #R$F4B4 on the stack as the return address.
  $F4B2,$02 Jump to the routine (using the stack).
N $F4B4 The routine returns here.
@ $F4B4 label=Call_Machine_Code_Return
  $F4B4,$01 Restore #REGaf from the stack.
  $F4B5,$02 Copy #REGbc into #REGhl (using the stack).
  $F4B7,$02 Restore #REGbc and #REGde from the stack.
  $F4B9,$01 Return.

u $F4BA
  $F4BA,$82

c $F53C Fade Screen
@ $F53C label=Fade_Screen
D $F53C Fades away the top two thirds of the screen, by taking one off the
. INK of every square each time until every INK is #INK$00.
  $F53C,$03 Set a counter in #REGde for the squares already faded.
  $F53F,$03 Point #REGhl at #N$5800 (attribute buffer).
@ $F542 label=Fade_Screen_Loop
  $F542,$01 Fetch the attribute.
  $F543,$02,b$01 Keep only bits 0-2, the INK.
  $F545,$04 Jump to #R$F55C if the INK is #INK$00.
  $F549,$02 Take one off the INK.
  $F54B,$01 Fetch the attribute again.
  $F54C,$02,b$01 Keep only bits 3-7.
  $F54E,$02 Set the new INK and write it back.
@ $F550 label=Fade_Screen_Next
  $F550,$01 Move on to the next square.
  $F551,$05 Jump to #R$F542 until all #N$0200 squares have been done.
  $F556,$04 Wait for four frames.
  $F55A,$02 Jump to #R$F53C.
N $F55C This square has already faded, so count it. Once every square has
. faded, the screen is finished.
@ $F55C label=Fade_Screen_Count
  $F55C,$01 Count the square as faded.
  $F55D,$05 Jump to #R$F550 unless all #N$0200 squares have faded.
  $F562,$01 Return.

u $F563
  $F563,$15

b $F578 Graphics: Helicopter
@ $F578 label=Graphics_Helicopter
D $F578 Eighteen frames, each four bytes wide and #N$10 pixel lines high, which
. #R$DFA9 picks between for the way the helicopter is facing, turning and
. tilting. Most of them are in pairs, with the rotor in a different position.
N $F578 Frame #N$01.
  $F578,$40,$04 #UDGARRAY4,$47,$02,$04($F578-$F59B-$01-$20)(helicopter-01)
N $F5B8 Frame #N$02.
  $F5B8,$40,$04 #UDGARRAY4,$47,$02,$04($F5B8-$F5DB-$01-$20)(helicopter-02)
N $F5F8 Frame #N$03.
  $F5F8,$40,$04 #UDGARRAY4,$47,$02,$04($F5F8-$F61B-$01-$20)(helicopter-03)
N $F638 Frame #N$04.
  $F638,$40,$04 #UDGARRAY4,$47,$02,$04($F638-$F65B-$01-$20)(helicopter-04)
N $F678 Frame #N$05.
  $F678,$40,$04 #UDGARRAY4,$47,$02,$04($F678-$F69B-$01-$20)(helicopter-05)
N $F6B8 Frame #N$06.
  $F6B8,$40,$04 #UDGARRAY4,$47,$02,$04($F6B8-$F6DB-$01-$20)(helicopter-06)
N $F6F8 Frame #N$07.
  $F6F8,$40,$04 #UDGARRAY4,$47,$02,$04($F6F8-$F71B-$01-$20)(helicopter-07)
N $F738 Frame #N$08.
  $F738,$40,$04 #UDGARRAY4,$47,$02,$04($F738-$F75B-$01-$20)(helicopter-08)
N $F778 Frame #N$09.
  $F778,$40,$04 #UDGARRAY4,$47,$02,$04($F778-$F79B-$01-$20)(helicopter-09)
N $F7B8 Frame #N$0A.
  $F7B8,$40,$04 #UDGARRAY4,$47,$02,$04($F7B8-$F7DB-$01-$20)(helicopter-10)
N $F7F8 Frame #N$0B.
  $F7F8,$40,$04 #UDGARRAY4,$47,$02,$04($F7F8-$F81B-$01-$20)(helicopter-11)
N $F838 Frame #N$0C.
  $F838,$40,$04 #UDGARRAY4,$47,$02,$04($F838-$F85B-$01-$20)(helicopter-12)
N $F878 Frame #N$0D.
  $F878,$40,$04 #UDGARRAY4,$47,$02,$04($F878-$F89B-$01-$20)(helicopter-13)
N $F8B8 Frame #N$0E.
  $F8B8,$40,$04 #UDGARRAY4,$47,$02,$04($F8B8-$F8DB-$01-$20)(helicopter-14)
N $F8F8 Frame #N$0F.
  $F8F8,$40,$04 #UDGARRAY4,$47,$02,$04($F8F8-$F91B-$01-$20)(helicopter-15)
N $F938 Frame #N$10.
  $F938,$40,$04 #UDGARRAY4,$47,$02,$04($F938-$F95B-$01-$20)(helicopter-16)
N $F978 Frame #N$11.
  $F978,$40,$04 #UDGARRAY4,$47,$02,$04($F978-$F99B-$01-$20)(helicopter-17)
N $F9B8 Frame #N$12.
  $F9B8,$40,$04 #UDGARRAY4,$47,$02,$04($F9B8-$F9DB-$01-$20)(helicopter-18)

b $F9F8 Graphics: Flying Saucer
@ $F9F8 label=Graphics_Flying_Saucer
D $F9F8 Three frames, each two bytes wide and #N$08 pixel lines high, for the
. second sprite, which #R$8B03 bounces around room #N$0E.
N $F9F8 Frame #N$01.
  $F9F8,$10,$02 #UDGARRAY2,$46,$04,$02($F9F8-$F9F9-$01)(flying-saucer-1)
N $FA08 Frame #N$02.
  $FA08,$10,$02 #UDGARRAY2,$46,$04,$02($FA08-$FA09-$01)(flying-saucer-2)
N $FA18 Frame #N$03.
  $FA18,$10,$02 #UDGARRAY2,$46,$04,$02($FA18-$FA19-$01)(flying-saucer-3)

u $FA28
  $FA28,$0A

b $FA32 Graphics: Message Characters
@ $FA32 label=Graphics_Message_Characters
D $FA32 Characters #N$20 to #N($7F), used by #R$E8D7 with
. *#SKOOLKID$5C36(CHARS) pointing #N$0100 bytes before them, for message codes
. #N$00 to #N$5F. They are the pieces which make up the messages, rather than
. an alphabet: parts of the credits and the logo, and the halves of tall
. letters.
  $FA32,$08 #N((#PC-$FA32)/$08+$20): #UDG(#PC)
L $FA32,$08,$60

b $FD32 Graphics: Title Characters
@ $FD32 label=Graphics_Title_Characters
D $FD32 Characters #N$21 to #N$41 of the second set used by #R$E8D7, with
. *#SKOOLKID$5C36(CHARS) pointing #N$0108 bytes before them, for message
. codes #N$60 to #N$80. Character #N$44 of the same set is at #R$FE4A, after
. the two frames of #R$FE3A.
  $FD32,$08 #N((#PC-$FD32)/$08+$21): #UDG(#PC)
L $FD32,$08,$21

b $FE3A Graphics: Missile
@ $FE3A label=Graphics_Missile
D $FE3A The two frames of the missile, drawn by #R$DA13 as characters #N$21 and
. #N($22), with *#SKOOLKID$5C36(CHARS) set by #R$DF85.
N $FE3A #UDGTABLE(default,centre,centre)
. { #UDGARRAY1,$45,$04($FE3A)(missile-1)
. | #UDGARRAY1,$45,$04($FE42)(missile-2) }
. UDGTABLE#
  $FE3A,$08 #N($21): #UDG(#PC)
  $FE42,$08 #N($22): #UDG(#PC)

b $FE4A Graphics: Solid Block
@ $FE4A label=Graphics_Solid_Block
D $FE4A Character #N$44 of the second set used by #R$E8D7 (see #R$FD32),
. printed by message code #N$83 in #R$FEAE.
  $FE4A,$08 #N($44): #UDG(#PC)

u $FE52
  $FE52,$4A

b $FE9C Message: Title
@ $FE9C label=Message_Title
D $FE9C "THE", printed by #R$E8D7 for the first line of the title page, from
. #R$AFD9.
N $FE9C #UDGTABLE
. { #MESSAGE($FE9C,$03,$01,$06)(message-title) }
. UDGTABLE#
  $FE9C,$03 "THE".
  $FE9F,$01 Terminator.

b $FEA0 Message: Licensed
@ $FEA0 label=Message_Licensed
D $FEA0 "OFFICIALY LICENSED" (spelt with one "L"), printed by #R$E8D7 for the
. second line of the title page, from #R$AFD9.
N $FEA0 #UDGTABLE
. { #MESSAGE($FEA0,$0D,$01,$06)(message-licensed) }
. UDGTABLE#
  $FEA0,$0D "OFFICIALY LICENSED".
  $FEAD,$01 Terminator.

b $FEAE Message: Airwolf Logo
@ $FEAE label=Message_Airwolf_Logo
D $FEAE The "AIRWOLF" logo with a wing on each side, printed by #R$E8D7 for the
. title page, from #R$AFD9. It is a picture made from three rows of
. characters.
N $FEAE #UDGTABLE
. { #MESSAGE($FEAE,$1E,$03,$07,$05)(message-airwolf-logo) }
. UDGTABLE#
  $FEAE,$1E,$10 The top row of the logo.
  $FECC,$01 New line.
  $FECD,$1E,$10 The middle row of the logo.
  $FEEB,$01 New line.
  $FEEC,$1E,$10 The bottom row of the logo.
  $FF0A,$01 Terminator.

b $FF0B Message: Credits
@ $FF0B label=Message_Credits
D $FF0B "Game Design and Production Richard MK(?) Wilcox", printed by #R$E8D7
. for the title page, from #R$AFD9. The name is in handwriting.
N $FF0B #UDGTABLE
. { #MESSAGE($FF0B,$1F,$01,$06)(message-credits) }
. UDGTABLE#
  $FF0B,$12,$10 "Game Design and Production".
  $FF1D,$0D "Richard MK(?) Wilcox".
  $FF2A,$01 Terminator.

b $FF2B Message: Shoot
@ $FF2B label=Message_Shoot
D $FF2B "C TO SHOOT", printed by #R$E8D7 for the last lines of the title page,
. from #R$AFD9. The letters are two characters tall.
N $FF2B #UDGTABLE
. { #MESSAGE($FF2B,$0C,$02,$07,$06)(message-shoot) }
. UDGTABLE#
  $FF2B,$0C The top halves of "C TO SHOOT".
  $FF37,$01 New line.
  $FF38,$0C The bottom halves of "C TO SHOOT".
  $FF44,$01 Terminator.

u $FF45
  $FF45,$04

b $FF49 Message: High Score
@ $FF49 label=Message_High_Score
D $FF49 "HISCORE", printed by #R$E8D7 above the high score, from #R$B3D5. The
. letters are two characters tall.
N $FF49 #UDGTABLE
. { #MESSAGE($FF49,$07,$02,$07,$06)(message-high-score) }
. UDGTABLE#
  $FF49,$07 The top halves of "HISCORE".
  $FF50,$01 New line.
  $FF51,$07 The bottom halves of "HISCORE".
  $FF58,$01 Terminator.

u $FF59 Message: Score
@ $FF59 label=Message_Score
D $FF59 "SCORE", in the same format as the other messages, but nothing prints
. it.
N $FF59 #UDGTABLE
. { #MESSAGE($FF59,$05,$02,$07,$06)(message-score) }
. UDGTABLE#
B $FF59,$05 The top halves of "SCORE".
B $FF5E,$01 New line.
B $FF5F,$05 The bottom halves of "SCORE".
B $FF64,$01 Terminator.

b $FF65 Message: Complete
@ $FF65 label=Message_Complete
D $FF65 "CONGRATULATIONS", printed by #R$E8D7 when the game is completed, from
. #R$BB24. The letters are two characters tall.
N $FF65 #UDGTABLE
. { #MESSAGE($FF65,$0F,$02,$07,$05)(message-complete) }
. UDGTABLE#
  $FF65,$0F The top halves of "CONGRATULATIONS".
  $FF74,$01 New line.
  $FF75,$0F The bottom halves of "CONGRATULATIONS".
  $FF84,$01 Terminator.

b $FF85 Message: Complete Two
@ $FF85 label=Message_Complete_Two
D $FF85 "PILOT", printed by #R$E8D7 below #R$FF65 when the game is completed,
. from #R$BB24. The letters are two characters tall.
N $FF85 #UDGTABLE
. { #MESSAGE($FF85,$05,$02,$07,$05)(message-complete-two) }
. UDGTABLE#
  $FF85,$05 The top halves of "PILOT".
  $FF8A,$01 New line.
  $FF8B,$05 The bottom halves of "PILOT".
  $FF90,$01 Terminator.

u $FF91
  $FF91,$66

g $FFF7 High Score
@ $FFF7 label=High_Score
D $FFF7 Updated by #R$B3D5 at the end of each game.
W $FFF7,$02

g $FFF9 Scientist Number
@ $FFF9 label=Scientist_Number
D $FFF9 The number of the scientist being rescued, from #N($01) to #N$05.
. The delay at the end of #R$AD5E gets shorter as it goes up.
B $FFF9,$01

g $FFFA Room Three Column
@ $FFFA label=Room_Three_Column
D $FFFA The column #R$A98A draws next.
B $FFFA,$01

g $FFFB Room Three Delay
@ $FFFB label=Room_Three_Delay
D $FFFB The delay before #R$A98A draws again.
B $FFFB,$01

g $FFFC Room Two Row
@ $FFFC label=Room_Two_Row
D $FFFC The row #R$A942 draws next.
B $FFFC,$01

g $FFFD Room Two Delay
@ $FFFD label=Room_Two_Delay
D $FFFD The delay before #R$A942 draws again.
B $FFFD,$01

g $FFFE Bonus Counter
@ $FFFE label=Bonus_Counter
D $FFFE Counts down the times round #R$AD5E between each tick of the bonus.
B $FFFE,$01

g $FFFF Carrying Scientist
@ $FFFF label=Carrying_Scientist
D $FFFF Set to #N$01 by #R$B8C4 once the helicopter has picked up the
. scientist, and back to #N$00 by #R$B91E once it has landed at the base.
B $FFFF,$01

