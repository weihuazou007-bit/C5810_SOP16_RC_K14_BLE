.PHONY: clean All Project_Title Project_Build

All: Project_Title Project_Build

Project_Title:
	@echo "----------Building project:[ mcu_only - BuildSet ]----------"

Project_Build:
	@make -r -f mcu_only.mk -j 8 -C  ./ 


clean:
	@echo "----------Cleaning project:[ mcu_only - BuildSet ]----------"

