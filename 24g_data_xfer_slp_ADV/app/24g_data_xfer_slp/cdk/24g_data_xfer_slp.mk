##
## Auto Generated makefile by CDK
## Do not modify this file, and any manual changes will be erased!!!   
##
## BuildSet
ProjectName            :=24g_data_xfer_slp
ConfigurationName      :=BuildSet
WorkspacePath          :=./
ProjectPath            :=./
IntermediateDirectory  :=Obj
OutDir                 :=$(IntermediateDirectory)
User                   :=Administrator
Date                   :=28/09/2025
CDKPath                :=D:/HolyChip_IDE/cdk-windows-V2.24.5-20250108-1536/install
ToolchainPath          :=D:/HolyChip_IDE/cdk-windows-V2.24.5-20250108-1536/CDKRepo/Toolchain/XTGccElfNewlib/V3.0.1/R/
LinkerName             :=riscv64-unknown-elf-gcc
LinkerNameoption       :=
SIZE                   :=riscv64-unknown-elf-size
READELF                :=riscv64-unknown-elf-readelf
CHECKSUM               :=crc32
SharedObjectLinkerName :=
ObjectSuffix           :=.o
DependSuffix           :=.d
PreprocessSuffix       :=.i
DisassemSuffix         :=.asm
IHexSuffix             :=.ihex
BinSuffix              :=.bin
ExeSuffix              :=.elf
LibSuffix              :=.a
DebugSwitch            :=-g 
IncludeSwitch          :=-I
LibrarySwitch          :=-l
OutputSwitch           :=-o 
ElfInfoSwitch          :=-hlS
LibraryPathSwitch      :=-L
PreprocessorSwitch     :=-D
UnPreprocessorSwitch   :=-U
SourceSwitch           :=-c 
ObjdumpSwitch          :=-S
ObjcopySwitch          :=-O ihex
ObjcopyBinSwitch       :=-O binary
OutputFile             :=$(ProjectName)
ObjectSwitch           :=-o 
ArchiveOutputSwitch    := 
PreprocessOnlySwitch   :=-E
PreprocessOnlyDisableLineSwitch   :=-P
ObjectsFileList        :=$(IntermediateDirectory)/24g_data_xfer_slp.txt
MakeDirCommand         :=mkdir
LinkOptions            := -mcpu=e902m  -nostartfiles -Wl,--gc-sections -T"$(ProjectPath)/../../../modules/core/t1001/e902_2g4_sleep.ld" -pipe 
LinkOtherFlagsOption   :=--specs=nano.specs -Wl,-Map=$(ProjectPath)/Lst/$(OutputFile).map 
IncludePackagePath     :=
IncludeCPath           := $(IncludeSwitch). $(IncludeSwitch).. $(IncludeSwitch)../../../modules/core/riscv/E902/t1001 $(IncludeSwitch)../../../modules/core/riscv/E902 $(IncludeSwitch)../../../modules/core/t1001 $(IncludeSwitch)../../../modules/drv $(IncludeSwitch)../../../modules/drv/t1001 $(IncludeSwitch)../../../modules/misc $(IncludeSwitch)../../../hal/include  
IncludeAPath           := $(IncludeSwitch)D:/HolyChip_IDE/cdk-windows-V2.24.5-20250108-1536/install/CSKY/csi/csi_core/csi_cdk/ $(IncludeSwitch)D:/HolyChip_IDE/cdk-windows-V2.24.5-20250108-1536/install/CSKY/csi/csi_core/include/ $(IncludeSwitch)D:/HolyChip_IDE/cdk-windows-V2.24.5-20250108-1536/install/CSKY/csi/csi_driver/include/ $(IncludeSwitch). $(IncludeSwitch)../../../Libraries/BSP/inc $(IncludeSwitch)../../../Libraries/CMSIS/Device/Omniware/T1001/Include $(IncludeSwitch)../../../Libraries/CMSIS/Include $(IncludeSwitch)../../../Libraries/T1001_StdPeriph_Driver/inc $(IncludeSwitch)../../../Middlewares/Omniware/bt_timer $(IncludeSwitch)../../../Middlewares/Omniware/module_2g4 $(IncludeSwitch)../../../Middlewares/Omniware/sleep $(IncludeSwitch)../../../Middlewares/Omniware/vtimer $(IncludeSwitch)../../../include/bsp $(IncludeSwitch)../../../include/core $(IncludeSwitch)../../../include/core/riscv $(IncludeSwitch)../../../include/core/riscv/e902 $(IncludeSwitch)../../../include/drv  
Libs                   :=  $(LibrarySwitch)2g4_slp  
ArLibs                 := "lib2g4_slp.a" 
PackagesLibPath        :=
LibPath                :=$(LibraryPathSwitch)..  $(PackagesLibPath) 

##
## Common variables
## AR, CXX, CC, AS, CXXFLAGS and CFLAGS can be overriden using an environment variables
##
AR       :=riscv64-unknown-elf-ar rcu
CXX      :=riscv64-unknown-elf-g++
CC       :=riscv64-unknown-elf-gcc
AS       :=riscv64-unknown-elf-gcc
OBJDUMP  :=riscv64-unknown-elf-objdump
OBJCOPY  :=riscv64-unknown-elf-objcopy
CXXFLAGS :=-mcpu=e902m -O1  -g  -Wall -ffunction-sections -fdata-sections -pipe 
CFLAGS   :=-mcpu=e902m -O1  -g  -Wall -ffunction-sections -fdata-sections -pipe 
ASFLAGS  :=-mcpu=e902m  -Wa,--gstabs -ffunction-sections -fdata-sections -pipe 
PreprocessFlags  :=-mcpu=e902m -O1  -g  -Wall -ffunction-sections -fdata-sections -pipe 


Objects0=$(IntermediateDirectory)/24g_data_xfer_slp_main$(ObjectSuffix) $(IntermediateDirectory)/drv_omw_uart$(ObjectSuffix) $(IntermediateDirectory)/drv_omw_gpio$(ObjectSuffix) $(IntermediateDirectory)/drv_omw_timer$(ObjectSuffix) $(IntermediateDirectory)/misc_omw_dbg$(ObjectSuffix) $(IntermediateDirectory)/misc_Inital$(ObjectSuffix) $(IntermediateDirectory)/t1001_t1001_uart$(ObjectSuffix) $(IntermediateDirectory)/t1001_t1001_gpio$(ObjectSuffix) $(IntermediateDirectory)/drv_key_scan$(ObjectSuffix) $(IntermediateDirectory)/drv_omw_wdt$(ObjectSuffix) \
	$(IntermediateDirectory)/t1001_system$(ObjectSuffix) $(IntermediateDirectory)/t1001_t1001_it_2g4$(ObjectSuffix) $(IntermediateDirectory)/t1001_t1001_sleep_2g4$(ObjectSuffix) $(IntermediateDirectory)/t1001_crt0$(ObjectSuffix) $(IntermediateDirectory)/t1001_startup$(ObjectSuffix) $(IntermediateDirectory)/t1001_context_switch$(ObjectSuffix) 



Objects=$(Objects0) 

##
## Main Build Targets 
##
.PHONY: all
all: $(IntermediateDirectory)/$(OutputFile)

$(IntermediateDirectory)/$(OutputFile):  $(Objects) Always_Link 
	$(LinkerName) $(OutputSwitch) $(IntermediateDirectory)/$(OutputFile)$(ExeSuffix) $(LinkerNameoption) -Wl,-Map=$(ProjectPath)/Lst/$(OutputFile).map  @$(ObjectsFileList)  $(LinkOptions) $(LibPath) $(Libs) $(LinkOtherFlagsOption)
	-@mv $(ProjectPath)/Lst/$(OutputFile).map $(ProjectPath)/Lst/$(OutputFile).temp && $(READELF) $(ElfInfoSwitch) $(ProjectPath)/Obj/$(OutputFile)$(ExeSuffix) > $(ProjectPath)/Lst/$(OutputFile).map && echo ====================================================================== >> $(ProjectPath)/Lst/$(OutputFile).map && cat $(ProjectPath)/Lst/$(OutputFile).temp >> $(ProjectPath)/Lst/$(OutputFile).map && rm -rf $(ProjectPath)/Lst/$(OutputFile).temp
	$(OBJDUMP) $(ObjdumpSwitch) $(ProjectPath)/$(IntermediateDirectory)/$(OutputFile)$(ExeSuffix)  > $(ProjectPath)/Lst/$(OutputFile)$(DisassemSuffix) 
	@echo size of target:
	@$(SIZE) $(ProjectPath)$(IntermediateDirectory)/$(OutputFile)$(ExeSuffix) 
	@echo -n checksum value of target:  
	@$(CHECKSUM) $(ProjectPath)/$(IntermediateDirectory)/$(OutputFile)$(ExeSuffix) 
	@24g_data_xfer_slp.modify.bat $(IntermediateDirectory) $(OutputFile)$(ExeSuffix) 

Always_Link:


##
## Objects
##
$(IntermediateDirectory)/24g_data_xfer_slp_main$(ObjectSuffix): ../main.c  
	$(CC) $(SourceSwitch) ../main.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/24g_data_xfer_slp_main$(ObjectSuffix) -MF$(IntermediateDirectory)/24g_data_xfer_slp_main$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/24g_data_xfer_slp_main$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/24g_data_xfer_slp_main$(PreprocessSuffix): ../main.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/24g_data_xfer_slp_main$(PreprocessSuffix) ../main.c

$(IntermediateDirectory)/drv_omw_uart$(ObjectSuffix): ../../../modules/drv/omw_uart.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_uart.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_uart$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_uart$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_uart$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_uart$(PreprocessSuffix): ../../../modules/drv/omw_uart.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_uart$(PreprocessSuffix) ../../../modules/drv/omw_uart.c

$(IntermediateDirectory)/drv_omw_gpio$(ObjectSuffix): ../../../modules/drv/omw_gpio.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_gpio.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_gpio$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_gpio$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_gpio$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_gpio$(PreprocessSuffix): ../../../modules/drv/omw_gpio.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_gpio$(PreprocessSuffix) ../../../modules/drv/omw_gpio.c

$(IntermediateDirectory)/drv_omw_timer$(ObjectSuffix): ../../../modules/drv/omw_timer.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_timer.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_timer$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_timer$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_timer$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_timer$(PreprocessSuffix): ../../../modules/drv/omw_timer.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_timer$(PreprocessSuffix) ../../../modules/drv/omw_timer.c

$(IntermediateDirectory)/misc_omw_dbg$(ObjectSuffix): ../../../modules/misc/omw_dbg.c  
	$(CC) $(SourceSwitch) ../../../modules/misc/omw_dbg.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/misc_omw_dbg$(ObjectSuffix) -MF$(IntermediateDirectory)/misc_omw_dbg$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/misc_omw_dbg$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/misc_omw_dbg$(PreprocessSuffix): ../../../modules/misc/omw_dbg.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/misc_omw_dbg$(PreprocessSuffix) ../../../modules/misc/omw_dbg.c

$(IntermediateDirectory)/misc_Inital$(ObjectSuffix): ../../../modules/misc/Inital.c  
	$(CC) $(SourceSwitch) ../../../modules/misc/Inital.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/misc_Inital$(ObjectSuffix) -MF$(IntermediateDirectory)/misc_Inital$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/misc_Inital$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/misc_Inital$(PreprocessSuffix): ../../../modules/misc/Inital.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/misc_Inital$(PreprocessSuffix) ../../../modules/misc/Inital.c

$(IntermediateDirectory)/t1001_t1001_uart$(ObjectSuffix): ../../../modules/drv/t1001/t1001_uart.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/t1001/t1001_uart.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/t1001_t1001_uart$(ObjectSuffix) -MF$(IntermediateDirectory)/t1001_t1001_uart$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/t1001_t1001_uart$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/t1001_t1001_uart$(PreprocessSuffix): ../../../modules/drv/t1001/t1001_uart.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/t1001_t1001_uart$(PreprocessSuffix) ../../../modules/drv/t1001/t1001_uart.c

$(IntermediateDirectory)/t1001_t1001_gpio$(ObjectSuffix): ../../../modules/drv/t1001/t1001_gpio.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/t1001/t1001_gpio.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/t1001_t1001_gpio$(ObjectSuffix) -MF$(IntermediateDirectory)/t1001_t1001_gpio$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/t1001_t1001_gpio$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/t1001_t1001_gpio$(PreprocessSuffix): ../../../modules/drv/t1001/t1001_gpio.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/t1001_t1001_gpio$(PreprocessSuffix) ../../../modules/drv/t1001/t1001_gpio.c

$(IntermediateDirectory)/drv_key_scan$(ObjectSuffix): ../../../modules/drv/key_scan.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/key_scan.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_key_scan$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_key_scan$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_key_scan$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_key_scan$(PreprocessSuffix): ../../../modules/drv/key_scan.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_key_scan$(PreprocessSuffix) ../../../modules/drv/key_scan.c

$(IntermediateDirectory)/drv_omw_wdt$(ObjectSuffix): ../../../modules/drv/omw_wdt.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_wdt.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_wdt$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_wdt$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_wdt$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_wdt$(PreprocessSuffix): ../../../modules/drv/omw_wdt.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_wdt$(PreprocessSuffix) ../../../modules/drv/omw_wdt.c

$(IntermediateDirectory)/t1001_system$(ObjectSuffix): ../../../modules/core/t1001/system.c  
	$(CC) $(SourceSwitch) ../../../modules/core/t1001/system.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/t1001_system$(ObjectSuffix) -MF$(IntermediateDirectory)/t1001_system$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/t1001_system$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/t1001_system$(PreprocessSuffix): ../../../modules/core/t1001/system.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/t1001_system$(PreprocessSuffix) ../../../modules/core/t1001/system.c

$(IntermediateDirectory)/t1001_t1001_it_2g4$(ObjectSuffix): ../../../modules/core/t1001/t1001_it_2g4.c  
	$(CC) $(SourceSwitch) ../../../modules/core/t1001/t1001_it_2g4.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/t1001_t1001_it_2g4$(ObjectSuffix) -MF$(IntermediateDirectory)/t1001_t1001_it_2g4$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/t1001_t1001_it_2g4$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/t1001_t1001_it_2g4$(PreprocessSuffix): ../../../modules/core/t1001/t1001_it_2g4.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/t1001_t1001_it_2g4$(PreprocessSuffix) ../../../modules/core/t1001/t1001_it_2g4.c

$(IntermediateDirectory)/t1001_t1001_sleep_2g4$(ObjectSuffix): ../../../modules/core/t1001/t1001_sleep_2g4.c  
	$(CC) $(SourceSwitch) ../../../modules/core/t1001/t1001_sleep_2g4.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/t1001_t1001_sleep_2g4$(ObjectSuffix) -MF$(IntermediateDirectory)/t1001_t1001_sleep_2g4$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/t1001_t1001_sleep_2g4$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/t1001_t1001_sleep_2g4$(PreprocessSuffix): ../../../modules/core/t1001/t1001_sleep_2g4.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/t1001_t1001_sleep_2g4$(PreprocessSuffix) ../../../modules/core/t1001/t1001_sleep_2g4.c

$(IntermediateDirectory)/t1001_crt0$(ObjectSuffix): ../../../modules/core/riscv/E902/t1001/crt0.S  
	$(AS) $(SourceSwitch) ../../../modules/core/riscv/E902/t1001/crt0.S $(ASFLAGS) -MMD -MP -MT$(IntermediateDirectory)/t1001_crt0$(ObjectSuffix) -MF$(IntermediateDirectory)/t1001_crt0$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/t1001_crt0$(ObjectSuffix) $(IncludeAPath) $(IncludePackagePath)
Lst/t1001_crt0$(PreprocessSuffix): ../../../modules/core/riscv/E902/t1001/crt0.S
	$(CC) $(CFLAGS)$(IncludeAPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/t1001_crt0$(PreprocessSuffix) ../../../modules/core/riscv/E902/t1001/crt0.S

$(IntermediateDirectory)/t1001_startup$(ObjectSuffix): ../../../modules/core/riscv/E902/t1001/startup.c  
	$(CC) $(SourceSwitch) ../../../modules/core/riscv/E902/t1001/startup.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/t1001_startup$(ObjectSuffix) -MF$(IntermediateDirectory)/t1001_startup$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/t1001_startup$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/t1001_startup$(PreprocessSuffix): ../../../modules/core/riscv/E902/t1001/startup.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/t1001_startup$(PreprocessSuffix) ../../../modules/core/riscv/E902/t1001/startup.c

$(IntermediateDirectory)/t1001_context_switch$(ObjectSuffix): ../../../modules/core/riscv/E902/t1001/context_switch.S  
	$(AS) $(SourceSwitch) ../../../modules/core/riscv/E902/t1001/context_switch.S $(ASFLAGS) -MMD -MP -MT$(IntermediateDirectory)/t1001_context_switch$(ObjectSuffix) -MF$(IntermediateDirectory)/t1001_context_switch$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/t1001_context_switch$(ObjectSuffix) $(IncludeAPath) $(IncludePackagePath)
Lst/t1001_context_switch$(PreprocessSuffix): ../../../modules/core/riscv/E902/t1001/context_switch.S
	$(CC) $(CFLAGS)$(IncludeAPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/t1001_context_switch$(PreprocessSuffix) ../../../modules/core/riscv/E902/t1001/context_switch.S


-include $(IntermediateDirectory)/*$(DependSuffix)
