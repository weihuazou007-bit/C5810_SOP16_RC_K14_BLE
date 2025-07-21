.PHONY: clean All Project_Title Project_Build

All: Project_Title Project_Build

Project_Title:
	@echo "----------Building project:[ 24g_data_xfer_slp - BuildSet ]----------"

Project_Build:
	@make -r -f 24g_data_xfer_slp.mk -j 12 -C  ./ 


clean:
	@echo "----------Cleaning project:[ 24g_data_xfer_slp - BuildSet ]----------"

