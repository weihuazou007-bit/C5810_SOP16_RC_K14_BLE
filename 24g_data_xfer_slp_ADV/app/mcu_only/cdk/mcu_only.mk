##
## Auto Generated makefile by CDK
## Do not modify this file, and any manual changes will be erased!!!   
##
## BuildSet
ProjectName            :=mcu_only
ConfigurationName      :=BuildSet
WorkspacePath          :=./
ProjectPath            :=./
IntermediateDirectory  :=Obj
OutDir                 :=$(IntermediateDirectory)
User                   :=92887
Date                   :=27/11/2024
CDKPath                :=E:/C-Sky/CDK
ToolchainPath          :=E:/C-Sky/CDKRepo/Toolchain/XTGccElfNewlib/V2.6.1/R/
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
ObjectsFileList        :=mcu_only.txt
MakeDirCommand         :=mkdir
LinkOptions            := -mcpu=e902m  --specs=nosys.specs  -nostartfiles -Wl,--gc-sections -T"$(ProjectPath)/../../../modules/core/t1001/e902.ld"
LinkOtherFlagsOption   :=
IncludePackagePath     :=
IncludeCPath           := $(IncludeSwitch). $(IncludeSwitch)../../../modules/misc $(IncludeSwitch)../../../rtos $(IncludeSwitch).. $(IncludeSwitch)../../../modules/ble/ $(IncludeSwitch)../../../modules/ble/v0 $(IncludeSwitch)../../../modules/ble/v0/base $(IncludeSwitch)../../../modules/ble/v0/common $(IncludeSwitch)../../../modules/ble/v0/controller $(IncludeSwitch)../../../modules/ble/v0/drivers $(IncludeSwitch)../../../modules/ble/v0/hci $(IncludeSwitch)../../../modules/ble/v0/host $(IncludeSwitch)../../../modules/ble/v0/utils $(IncludeSwitch)../../../modules/core/riscv/E902 $(IncludeSwitch)../../../modules/core/riscv/E902/t1001 $(IncludeSwitch)../../../modules/core/t1001 $(IncludeSwitch)../../../modules/drv $(IncludeSwitch)../../../modules/drv/t1001 $(IncludeSwitch)../../../modules/misc $(IncludeSwitch)../../../rtos/lite_sch $(IncludeSwitch)../../../modules/svc  
IncludeAPath           := $(IncludeSwitch). $(IncludeSwitch).. $(IncludeSwitch)../../../modules/ble/v0 $(IncludeSwitch)../../../modules/ble/v0/base $(IncludeSwitch)../../../modules/ble/v0/common $(IncludeSwitch)../../../modules/ble/v0/controller $(IncludeSwitch)../../../modules/ble/v0/drivers $(IncludeSwitch)../../../modules/ble/v0/hci $(IncludeSwitch)../../../modules/ble/v0/host $(IncludeSwitch)../../../modules/ble/v0/utils $(IncludeSwitch)../../../modules/core/riscv/E902 $(IncludeSwitch)../../../modules/core/riscv/E902/t1001 $(IncludeSwitch)../../../modules/core/t1001 $(IncludeSwitch)../../../modules/drv $(IncludeSwitch)../../../modules/drv/t1001 $(IncludeSwitch)../../../modules/misc $(IncludeSwitch)../../../rtos/lite_sch $(IncludeSwitch)../../../modules/svc  
Libs                   :=
ArLibs                 := 
PackagesLibPath        :=
LibPath                :=$(LibraryPathSwitch)../../../modules  $(PackagesLibPath) 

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
CXXFLAGS := -mcpu=e902m    -O1  -g  -Wall -ffunction-sections -fdata-sections 
CFLAGS   := -mcpu=e902m    -O1  -g  -Wall -ffunction-sections -fdata-sections 
ASFLAGS  := -mcpu=e902m     -Wa,-gdwarf-2  -ffunction-sections -fdata-sections  
PreprocessFlags  := -mcpu=e902m    -O1  -g  -Wall -ffunction-sections -fdata-sections 


Objects0=$(IntermediateDirectory)/mcu_only_app_main$(ObjectSuffix) $(IntermediateDirectory)/drv_omw_flash$(ObjectSuffix) $(IntermediateDirectory)/drv_omw_gpio$(ObjectSuffix) $(IntermediateDirectory)/drv_omw_uart$(ObjectSuffix) $(IntermediateDirectory)/drv_omw_cmd$(ObjectSuffix) $(IntermediateDirectory)/drv_omw_iic$(ObjectSuffix) $(IntermediateDirectory)/drv_omw_spis$(ObjectSuffix) $(IntermediateDirectory)/drv_omw_clkcal$(ObjectSuffix) $(IntermediateDirectory)/drv_omw_gpadc$(ObjectSuffix) $(IntermediateDirectory)/drv_omw_sdma$(ObjectSuffix) \
	$(IntermediateDirectory)/drv_omw_spim$(ObjectSuffix) $(IntermediateDirectory)/drv_omw_timer$(ObjectSuffix) $(IntermediateDirectory)/drv_omw_wdt$(ObjectSuffix) $(IntermediateDirectory)/drv_omw_sys$(ObjectSuffix) $(IntermediateDirectory)/misc_omw_dbg$(ObjectSuffix) $(IntermediateDirectory)/t1001_system$(ObjectSuffix) $(IntermediateDirectory)/t1001_t1001_it$(ObjectSuffix) $(IntermediateDirectory)/t1001_t1001_rtc$(ObjectSuffix) $(IntermediateDirectory)/t1001_t1001_vtimer$(ObjectSuffix) $(IntermediateDirectory)/t1001_t1001_gpio$(ObjectSuffix) \
	$(IntermediateDirectory)/t1001_t1001_uart$(ObjectSuffix) $(IntermediateDirectory)/t1001_crt0$(ObjectSuffix) $(IntermediateDirectory)/t1001_startup$(ObjectSuffix) 



Objects=$(Objects0) 

##
## Main Build Targets 
##
.PHONY: all
all: $(IntermediateDirectory)/$(OutputFile)

$(IntermediateDirectory)/$(OutputFile):  $(Objects) Always_Link 
	$(LinkerName) $(OutputSwitch) $(IntermediateDirectory)/$(OutputFile)$(ExeSuffix) $(LinkerNameoption) @$(ObjectsFileList)  $(LinkOptions) $(LibPath) $(Libs) $(LinkOtherFlagsOption)
	$(OBJDUMP) $(ObjdumpSwitch) $(ProjectPath)/$(IntermediateDirectory)/$(OutputFile)$(ExeSuffix)  > $(ProjectPath)/Lst/$(OutputFile)$(DisassemSuffix) 
	@echo size of target:
	@$(SIZE) $(ProjectPath)$(IntermediateDirectory)/$(OutputFile)$(ExeSuffix) 
	@echo -n checksum value of target:  
	@$(CHECKSUM) $(ProjectPath)/$(IntermediateDirectory)/$(OutputFile)$(ExeSuffix) 
	@mcu_only.modify.bat $(IntermediateDirectory) $(OutputFile)$(ExeSuffix) 

Always_Link:


##
## Objects
##
$(IntermediateDirectory)/mcu_only_app_main$(ObjectSuffix): ../app_main.c  
	$(CC) $(SourceSwitch) ../app_main.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/mcu_only_app_main$(ObjectSuffix) -MF$(IntermediateDirectory)/mcu_only_app_main$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/mcu_only_app_main$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/mcu_only_app_main$(PreprocessSuffix): ../app_main.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/mcu_only_app_main$(PreprocessSuffix) ../app_main.c

$(IntermediateDirectory)/drv_omw_flash$(ObjectSuffix): ../../../modules/drv/omw_flash.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_flash.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_flash$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_flash$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_flash$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_flash$(PreprocessSuffix): ../../../modules/drv/omw_flash.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_flash$(PreprocessSuffix) ../../../modules/drv/omw_flash.c

$(IntermediateDirectory)/drv_omw_gpio$(ObjectSuffix): ../../../modules/drv/omw_gpio.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_gpio.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_gpio$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_gpio$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_gpio$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_gpio$(PreprocessSuffix): ../../../modules/drv/omw_gpio.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_gpio$(PreprocessSuffix) ../../../modules/drv/omw_gpio.c

$(IntermediateDirectory)/drv_omw_uart$(ObjectSuffix): ../../../modules/drv/omw_uart.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_uart.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_uart$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_uart$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_uart$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_uart$(PreprocessSuffix): ../../../modules/drv/omw_uart.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_uart$(PreprocessSuffix) ../../../modules/drv/omw_uart.c

$(IntermediateDirectory)/drv_omw_cmd$(ObjectSuffix): ../../../modules/drv/omw_cmd.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_cmd.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_cmd$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_cmd$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_cmd$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_cmd$(PreprocessSuffix): ../../../modules/drv/omw_cmd.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_cmd$(PreprocessSuffix) ../../../modules/drv/omw_cmd.c

$(IntermediateDirectory)/drv_omw_iic$(ObjectSuffix): ../../../modules/drv/omw_iic.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_iic.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_iic$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_iic$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_iic$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_iic$(PreprocessSuffix): ../../../modules/drv/omw_iic.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_iic$(PreprocessSuffix) ../../../modules/drv/omw_iic.c

$(IntermediateDirectory)/drv_omw_spis$(ObjectSuffix): ../../../modules/drv/omw_spis.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_spis.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_spis$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_spis$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_spis$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_spis$(PreprocessSuffix): ../../../modules/drv/omw_spis.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_spis$(PreprocessSuffix) ../../../modules/drv/omw_spis.c

$(IntermediateDirectory)/drv_omw_clkcal$(ObjectSuffix): ../../../modules/drv/omw_clkcal.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_clkcal.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_clkcal$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_clkcal$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_clkcal$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_clkcal$(PreprocessSuffix): ../../../modules/drv/omw_clkcal.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_clkcal$(PreprocessSuffix) ../../../modules/drv/omw_clkcal.c

$(IntermediateDirectory)/drv_omw_gpadc$(ObjectSuffix): ../../../modules/drv/omw_gpadc.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_gpadc.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_gpadc$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_gpadc$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_gpadc$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_gpadc$(PreprocessSuffix): ../../../modules/drv/omw_gpadc.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_gpadc$(PreprocessSuffix) ../../../modules/drv/omw_gpadc.c

$(IntermediateDirectory)/drv_omw_sdma$(ObjectSuffix): ../../../modules/drv/omw_sdma.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_sdma.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_sdma$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_sdma$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_sdma$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_sdma$(PreprocessSuffix): ../../../modules/drv/omw_sdma.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_sdma$(PreprocessSuffix) ../../../modules/drv/omw_sdma.c

$(IntermediateDirectory)/drv_omw_spim$(ObjectSuffix): ../../../modules/drv/omw_spim.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_spim.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_spim$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_spim$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_spim$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_spim$(PreprocessSuffix): ../../../modules/drv/omw_spim.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_spim$(PreprocessSuffix) ../../../modules/drv/omw_spim.c

$(IntermediateDirectory)/drv_omw_timer$(ObjectSuffix): ../../../modules/drv/omw_timer.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_timer.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_timer$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_timer$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_timer$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_timer$(PreprocessSuffix): ../../../modules/drv/omw_timer.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_timer$(PreprocessSuffix) ../../../modules/drv/omw_timer.c

$(IntermediateDirectory)/drv_omw_wdt$(ObjectSuffix): ../../../modules/drv/omw_wdt.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_wdt.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_wdt$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_wdt$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_wdt$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_wdt$(PreprocessSuffix): ../../../modules/drv/omw_wdt.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_wdt$(PreprocessSuffix) ../../../modules/drv/omw_wdt.c

$(IntermediateDirectory)/drv_omw_sys$(ObjectSuffix): ../../../modules/drv/omw_sys.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/omw_sys.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/drv_omw_sys$(ObjectSuffix) -MF$(IntermediateDirectory)/drv_omw_sys$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/drv_omw_sys$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/drv_omw_sys$(PreprocessSuffix): ../../../modules/drv/omw_sys.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/drv_omw_sys$(PreprocessSuffix) ../../../modules/drv/omw_sys.c

$(IntermediateDirectory)/misc_omw_dbg$(ObjectSuffix): ../../../modules/misc/omw_dbg.c  
	$(CC) $(SourceSwitch) ../../../modules/misc/omw_dbg.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/misc_omw_dbg$(ObjectSuffix) -MF$(IntermediateDirectory)/misc_omw_dbg$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/misc_omw_dbg$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/misc_omw_dbg$(PreprocessSuffix): ../../../modules/misc/omw_dbg.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/misc_omw_dbg$(PreprocessSuffix) ../../../modules/misc/omw_dbg.c

$(IntermediateDirectory)/t1001_system$(ObjectSuffix): ../../../modules/core/t1001/system.c  
	$(CC) $(SourceSwitch) ../../../modules/core/t1001/system.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/t1001_system$(ObjectSuffix) -MF$(IntermediateDirectory)/t1001_system$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/t1001_system$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/t1001_system$(PreprocessSuffix): ../../../modules/core/t1001/system.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/t1001_system$(PreprocessSuffix) ../../../modules/core/t1001/system.c

$(IntermediateDirectory)/t1001_t1001_it$(ObjectSuffix): ../../../modules/core/t1001/t1001_it.c  
	$(CC) $(SourceSwitch) ../../../modules/core/t1001/t1001_it.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/t1001_t1001_it$(ObjectSuffix) -MF$(IntermediateDirectory)/t1001_t1001_it$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/t1001_t1001_it$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/t1001_t1001_it$(PreprocessSuffix): ../../../modules/core/t1001/t1001_it.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/t1001_t1001_it$(PreprocessSuffix) ../../../modules/core/t1001/t1001_it.c

$(IntermediateDirectory)/t1001_t1001_rtc$(ObjectSuffix): ../../../modules/core/t1001/t1001_rtc.c  
	$(CC) $(SourceSwitch) ../../../modules/core/t1001/t1001_rtc.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/t1001_t1001_rtc$(ObjectSuffix) -MF$(IntermediateDirectory)/t1001_t1001_rtc$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/t1001_t1001_rtc$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/t1001_t1001_rtc$(PreprocessSuffix): ../../../modules/core/t1001/t1001_rtc.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/t1001_t1001_rtc$(PreprocessSuffix) ../../../modules/core/t1001/t1001_rtc.c

$(IntermediateDirectory)/t1001_t1001_vtimer$(ObjectSuffix): ../../../modules/core/t1001/t1001_vtimer.c  
	$(CC) $(SourceSwitch) ../../../modules/core/t1001/t1001_vtimer.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/t1001_t1001_vtimer$(ObjectSuffix) -MF$(IntermediateDirectory)/t1001_t1001_vtimer$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/t1001_t1001_vtimer$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/t1001_t1001_vtimer$(PreprocessSuffix): ../../../modules/core/t1001/t1001_vtimer.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/t1001_t1001_vtimer$(PreprocessSuffix) ../../../modules/core/t1001/t1001_vtimer.c

$(IntermediateDirectory)/t1001_t1001_gpio$(ObjectSuffix): ../../../modules/drv/t1001/t1001_gpio.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/t1001/t1001_gpio.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/t1001_t1001_gpio$(ObjectSuffix) -MF$(IntermediateDirectory)/t1001_t1001_gpio$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/t1001_t1001_gpio$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/t1001_t1001_gpio$(PreprocessSuffix): ../../../modules/drv/t1001/t1001_gpio.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/t1001_t1001_gpio$(PreprocessSuffix) ../../../modules/drv/t1001/t1001_gpio.c

$(IntermediateDirectory)/t1001_t1001_uart$(ObjectSuffix): ../../../modules/drv/t1001/t1001_uart.c  
	$(CC) $(SourceSwitch) ../../../modules/drv/t1001/t1001_uart.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/t1001_t1001_uart$(ObjectSuffix) -MF$(IntermediateDirectory)/t1001_t1001_uart$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/t1001_t1001_uart$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/t1001_t1001_uart$(PreprocessSuffix): ../../../modules/drv/t1001/t1001_uart.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/t1001_t1001_uart$(PreprocessSuffix) ../../../modules/drv/t1001/t1001_uart.c

$(IntermediateDirectory)/t1001_crt0$(ObjectSuffix): ../../../modules/core/riscv/E902/t1001/crt0.S  
	$(AS) $(SourceSwitch) ../../../modules/core/riscv/E902/t1001/crt0.S $(ASFLAGS) -MMD -MP -MT$(IntermediateDirectory)/t1001_crt0$(ObjectSuffix) -MF$(IntermediateDirectory)/t1001_crt0$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/t1001_crt0$(ObjectSuffix) $(IncludeAPath) $(IncludePackagePath)
Lst/t1001_crt0$(PreprocessSuffix): ../../../modules/core/riscv/E902/t1001/crt0.S
	$(CC) $(CFLAGS)$(IncludeAPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/t1001_crt0$(PreprocessSuffix) ../../../modules/core/riscv/E902/t1001/crt0.S

$(IntermediateDirectory)/t1001_startup$(ObjectSuffix): ../../../modules/core/riscv/E902/t1001/startup.c  
	$(CC) $(SourceSwitch) ../../../modules/core/riscv/E902/t1001/startup.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/t1001_startup$(ObjectSuffix) -MF$(IntermediateDirectory)/t1001_startup$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/t1001_startup$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/t1001_startup$(PreprocessSuffix): ../../../modules/core/riscv/E902/t1001/startup.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/t1001_startup$(PreprocessSuffix) ../../../modules/core/riscv/E902/t1001/startup.c


-include $(IntermediateDirectory)/*$(DependSuffix)
