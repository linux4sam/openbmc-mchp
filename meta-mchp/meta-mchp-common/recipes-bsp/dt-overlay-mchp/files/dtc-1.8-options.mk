# dtc 1.8 removed the graph_child_address check and rejects
# -Wno-graph_child_address. Read after the dt-overlay-mchp Makefile, so its
# DTC_OPTIONS are kept except for that option.
DTC_OPTIONS := $(filter-out -Wno-graph_child_address,$(DTC_OPTIONS))
