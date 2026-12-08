#once

// Player movement/action bitmask flags returned in rax by Input_PlayerKeys*
#define INPUT_KEY_FORWARD  1
#define INPUT_KEY_BACKWARD 2
#define INPUT_KEY_LEFT     4
#define INPUT_KEY_RIGHT    8
#define INPUT_KEY_JUMP     16
#define INPUT_KEY_SNEAK    32
#define INPUT_KEY_SPRINT   64

// Core buffer & lifecycle (arguments in r0..r3, return values in rax)
#define Input_Init()              inline function std:input/init
#define Input_Clear()             inline function std:input/clear
#define Input_Length()            inline function std:input/length
#define Input_IsReady()           inline function std:input/is_ready
#define Input_ConsumeReady()      inline function std:input/consume_ready
#define Input_CharAt()            inline function std:input/char_at

// #2 NBT world & item text input (arguments in r0..r3, length in rax)
#define Input_ReadBook()          inline function std:input/read_book
#define Input_ReadLectern()       inline function std:input/read_lectern
#define Input_ReadSign()          inline function std:input/read_sign
#define Input_ReadItemName()      inline function std:input/read_item_name

// #3 English QWERTY chat virtual keyboard (non-OP /trigger std_input_kb)
#define Input_KeyboardOpen()      inline function std:input/keyboard_open
#define Input_KeyboardClose()     inline function std:input/keyboard_close
#define Input_KeyboardPoll()      inline function std:input/keyboard_poll

// #4 Native text dialog (Minecraft 1.21.6+)
#define Input_DialogOpen()        inline function std:input/dialog_open
#define Input_DialogOpenAll()     inline function std:input/dialog_open_all
#define Input_DialogPoll()        inline function std:input/dialog_poll

// #5 Real-time player input (Minecraft 1.21.2+)
#define Input_PlayerKeys()        inline function std:input/player_keys
#define Input_PlayerKeysNearest() inline function std:input/player_keys_nearest
#define Input_PlayerSlot()        inline function std:input/player_slot
#define Input_PlayerYaw100()      inline function std:input/player_yaw100
#define Input_PlayerPitch100()    inline function std:input/player_pitch100
