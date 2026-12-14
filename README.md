# useless-things
Some tries which didn't fully work out... maybe someone can use parts of it or... not... however :D    
    
[![Ask DeepWiki](https://deepwiki.com/badge.svg)](https://deepwiki.com/LaMitaOne/useless-things)    
    
 **BGFX_Delphi**     
     
Is a port of the FPC wrapper from https://github.com/Akira13641/PasBGFX. It compiles perfectly with zero compiler errors... but getting the actual C++ DLL built is a different story. I tried compiling the BGFX DLL myself, but after 6 hours of fighting the C++ build system, fixing missing files, and staring at endless syntax errors, I'm not even sure if it's officially possible anymore ^^.     
Anyway, maybe someone out there can actually compile the DLL or find one somewhere that isn't 7 years old. If you manage to get the DLL (API Version 115), this wrapper should theoretically work right out of the box! (maybe)    
       
 **WebGPU4Delphi**          
      
Is the start of a port of https://github.com/eliemichel/WebGPU-Cpp. The DLL loads, you get a surface, and yea... then loading something into it... BOOM! It explodes right into your face. Nah, seriously: It crashes constantly. I tried around a lot but couldn't get it running properly, so I let it be for now. But if someone wants to pick up the fight... this is a starting point. Got a color painted now yipeee but a cube crash at shader or pipeline...but anyway a bit more now...     
     
**Lenovo-IdeaPad-Backlight-Probe**    
   
A quick code-first FMX probe to control the keyboard backlight on Lenovo IdeaPad laptops directly via the `\\.\EnergyDrv` ACPI driver IOCTLs (for building an auto-off idle timer). On my older IdeaPad 5 (Ryzen 4500U), the Embedded Controller sadly keeps `Fn + Space` completely isolated from Windows, so the driver just shrugs and does nothing. However, on newer IdeaPad / Yoga models (2022/2023+ BIOS revisions with IOCTL `0x83102144` or `0x831020C4` support), this should actually work right out of the box! (maybe)    
<img height="200" alt="Unbenannt" src="https://github.com/user-attachments/assets/37f4e5c7-4eea-452a-ae30-70280c7a534d" />
                       
 **SkiaAdventure Isometric**          
-Working but only basics      
<img  height="200" alt="adventure" src="https://github.com/user-attachments/assets/085b71d7-e185-4a94-ae84-26e70d3838c5" />      
      
 **SkiaMadMarble**          
-Working but not so good      
<img height="200" alt="marble" src="https://github.com/user-attachments/assets/140a060e-9164-4a5c-91a3-83d914f8143d" />
       
 **SkiaQwirQ (kwirk)**          
-Those damn rotating parts...partly it works but they are really evilish :P      
<img height="200" alt="qwirq" src="https://github.com/user-attachments/assets/b22a9a40-79d7-4026-b514-74654898491c" />
      
 **SkiaVoxelCity**          
-Working but not so good      
<img height="200" alt="voxelcity" src="https://github.com/user-attachments/assets/0700cce3-f813-4669-bad2-5ed248027d31" />
           
 **Skia4Delphi Game Bones**           
-not working but Basics written down of 26 Retro games to...make them working :D      
