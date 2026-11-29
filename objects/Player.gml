#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
///Initialize Variables
grav = 0.3;
hsp = 0;
vsp = 0;
jumpspeed = 7;
smalljumpspeed = 6;
movespeed = 5;
jump_timer = 0;
jump_buffer = 0;
death_timer = 0;
image_speed = 0;
image_index = 0;
god = false;

#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
delta = room_speed / 30;

if (death_timer > 0 && !god)
{
    death_timer -= delta;
    image_angle += 15 * delta;
    
    if (vsp < 10)
    {
        vsp += grav * delta;
        if (vsp > 0)
        {
            vsp += grav * 0.5 * delta;
        }
    }
    
    hsp_final = hsp * delta;
    if (place_meeting(x + hsp_final, y, par_solid))
    {
        while (!place_meeting(x + sign(hsp_final), y, par_solid))
        {
            x += sign(hsp_final);
        }
        hsp = 0;
        hsp_final = 0;
    }
    x += hsp_final;
    
    vsp_final = vsp * delta;
    if (place_meeting(x, y + vsp_final, par_solid))
    {
        while (!place_meeting(x, y + sign(vsp_final), par_solid))
        {
            y += sign(vsp_final);
        }
        vsp = 0;
        vsp_final = 0;
    }
    y += vsp_final;
    
    if (death_timer <= 0)
    {
        room_restart();
    }
    exit;
}

//Get the player's input
key_right = keyboard_check(ord('D'));
key_left = -keyboard_check(ord('A'));
key_jump = keyboard_check_pressed(ord('W'));
key_fulljump = keyboard_check(vk_shift);

//React to inputs
move = key_left + key_right;
target_hsp = move * movespeed;
hsp += (target_hsp - hsp) * 0.25;

if (abs(hsp) < 0.05)
{
    hsp = 0;
}

if (hsp != 0)
{
    image_xscale = sign(hsp);
}

if (vsp < 10)
{
    vsp += grav * delta;
    if (vsp > 0)
    {
        vsp += grav * 0.5 * delta;
    }
}

if (place_meeting(x, y + 1, par_solid))
{
    jump_timer = 6;
}
else
{
    if (jump_timer > 0)
    {
        jump_timer -= delta;
    }
}

if (key_jump)
{
    jump_buffer = 6;
}
else
{
    if (jump_buffer > 0)
    {
        jump_buffer -= delta;
    }
}

if (jump_timer > 0 && jump_buffer > 0)
{
    if (key_fulljump)
    {
        vsp = -jumpspeed * delta;
    }
    else
    {
        vsp = -smalljumpspeed * delta;
    }
        
    jump_timer = 0;
    jump_buffer = 0;
}

//Horizontal Collision
hsp_final = hsp * delta;
if (place_meeting(x + hsp_final, y, par_solid))
{
    while (!place_meeting(x + sign(hsp_final), y, par_solid))
    {
        x += sign(hsp_final);
    }
    hsp = 0;
    hsp_final = 0;
}
x += hsp_final;

//Vertical Collision
vsp_final = vsp * delta;
if (place_meeting(x, y + vsp_final, par_solid))
{
    while (!place_meeting(x, y + sign(vsp_final), par_solid))
    {
        y += sign(vsp_final);
    }
    vsp = 0;
    vsp_final = 0;
}
y += vsp_final;

#define Collision_Spikes
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (death_timer == 0 && !god) 
{
    death_timer = 30;
    vsp = -5;
    hsp = -sign(hsp) * 2;
    if (hsp == 0)
    {
        hsp = -2;
    }
    image_index = image_number - 1;
}

#define Other_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (death_timer == 0 && !god)
{
    death_timer = 30;

    image_index = image_number - 1;
}

#define Other_40
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (death_timer == 0 && !god)
{
    death_timer = 30;
    image_index = image_number - 1;
}