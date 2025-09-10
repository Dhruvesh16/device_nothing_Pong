#!/bin/bash

# Color definitions for better output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

echo -e "${CYAN}======================================${NC}"
echo -e "${CYAN}    Nothing Phone (2) Build Setup    ${NC}"
echo -e "${CYAN}======================================${NC}"
echo ""

# Vendor 
echo -e "${YELLOW}[1/7] Setting up vendor files...${NC}"
echo -e "${BLUE}Cloning vendor repository (branch 16)...${NC}"
git clone https://gitea.com/dhruvesh17/vendor_nothing_Pong.git -b 16 vendor/nothing/Pong
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Vendor setup completed successfully${NC}"
else
    echo -e "${RED}✗ Vendor setup failed${NC}"
fi
echo ""

#kernel 
echo -e "${YELLOW}[2/7] Setting up kernel...${NC}"
echo -e "${BLUE}Cloning kernel repository (branch 16)...${NC}"

# Remove existing kernel directory if it exists
if [ -d "kernel/nothing/sm8475" ]; then
    echo -e "${BLUE}Removing existing kernel directory...${NC}"
    rm -rf kernel/nothing/sm8475
fi

git clone https://github.com/neikos4962/kernel_nothing_sm8475.git -b 16 kernel/nothing/sm8475
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Kernel clone completed successfully${NC}"
else
    echo -e "${RED}✗ Kernel clone failed${NC}"
    exit 1
fi

echo -e "${BLUE}Setting up KernelSU submodules...${NC}"
cd kernel/nothing/sm8475 || {
    echo -e "${RED}✗ Failed to enter kernel directory${NC}"
    exit 1
}

# Check if .gitmodules exists and initialize the correct submodules
if [ -f ".gitmodules" ]; then
    echo -e "${BLUE}Found .gitmodules, initializing submodules...${NC}"
    
    # Initialize KernelSU-Next and susfs4ksu submodules specifically
    if git submodule update --init KernelSU-Next; then
        echo -e "${GREEN}✓ KernelSU-Next initialized successfully${NC}"
    else
        echo -e "${YELLOW}⚠ KernelSU-Next initialization failed${NC}"
    fi
    
    if git submodule update --init susfs4ksu; then
        echo -e "${GREEN}✓ susfs4ksu initialized successfully${NC}"
    else
        echo -e "${YELLOW}⚠ susfs4ksu initialization failed${NC}"
    fi
    
    echo -e "${GREEN}✓ KernelSU submodules setup completed${NC}"
else
    echo -e "${YELLOW}⚠ No .gitmodules file found${NC}"
    if [ -d "KernelSU" ] || [ -d "KernelSU-Next" ]; then
        echo -e "${GREEN}✓ KernelSU directories found, setup appears complete${NC}"
    fi
fi

cd ../../..
echo ""

#HALs 
echo -e "${YELLOW}[3/7] Setting up Hardware Abstraction Layers (HALs)...${NC}"

echo -e "${BLUE}Setting up display HAL...${NC}"
rm -rf hardware/qcom-caf/sm8450/display
git clone https://github.com/Pong-Development/hardware_qcom-caf_sm8450_display.git hardware/qcom-caf/sm8450/display
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Display HAL setup completed${NC}"
else
    echo -e "${RED}✗ Display HAL setup failed${NC}"
fi

echo -e "${BLUE}Setting up audio primary HAL...${NC}"
rm -rf hardware/qcom-caf/sm8450/audio/primary-hal
git clone https://github.com/Pong-Development/hardware_qcom_audio-ar.git hardware/qcom-caf/sm8450/audio/primary-hal
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Audio primary HAL setup completed${NC}"
else
    echo -e "${RED}✗ Audio primary HAL setup failed${NC}"
fi

echo -e "${BLUE}Setting up audio PAL...${NC}"
rm -rf hardware/qcom-caf/sm8450/audio/pal
git clone https://github.com/Pong-Development/vendor_qcom_opensource_arpal-lx.git hardware/qcom-caf/sm8450/audio/pal
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Audio PAL setup completed${NC}"
else
    echo -e "${RED}✗ Audio PAL setup failed${NC}"
fi

echo -e "${BLUE}Setting up audio AGM...${NC}"
rm -rf hardware/qcom-caf/sm8450/audio/agm
git clone https://github.com/Pong-Development/vendor_qcom_opensource_agm.git hardware/qcom-caf/sm8450/audio/agm
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Audio AGM setup completed${NC}"
else
    echo -e "${RED}✗ Audio AGM setup failed${NC}"
fi

echo -e "${BLUE}Setting up audio graph services...${NC}"
rm -rf hardware/qcom-caf/sm8450/audio/graphservices
git clone https://github.com/Pong-Development/vendor_qcom_opensource_audioreach-graphservices.git hardware/qcom-caf/sm8450/audio/graphservices
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Audio graph services setup completed${NC}"
else
    echo -e "${RED}✗ Audio graph services setup failed${NC}"
fi
echo -e "${GREEN}✓ All HALs setup completed${NC}"
echo ""

#Glyph Interface
echo -e "${YELLOW}[4/7] Setting up Glyph Interface...${NC}"
echo -e "${BLUE}Cloning ParanoidGlyph for Phone (2)...${NC}"
git clone https://github.com/Pong-Development/packages_apps_ParanoidGlyph.git packages/apps/ParanoidGlyphPhone2
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ ParanoidGlyph setup completed${NC}"
else
    echo -e "${RED}✗ ParanoidGlyph setup failed${NC}"
fi
echo ""

#Dolby Audio
echo -e "${YELLOW}[5/7] Setting up Dolby Audio...${NC}"
echo -e "${BLUE}Cloning Dolby hardware support...${NC}"
git clone https://github.com/Pong-Development/hardware_dolby.git hardware/dolby
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Dolby hardware setup completed${NC}"
else
    echo -e "${RED}✗ Dolby hardware setup failed${NC}"
fi
echo ""

#Glyph Adapter
echo -e "${YELLOW}[6/7] Setting up Glyph Adapter...${NC}"
echo -e "${BLUE}Cloning Glyph Adapter application...${NC}"
git clone https://github.com/Pong-Development/packages_apps_GlyphAdapter.git packages/apps/GlyphAdapter
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Glyph Adapter setup completed${NC}"
else
    echo -e "${RED}✗ Glyph Adapter setup failed${NC}"
fi
echo ""

#Sound Trigger HAL
echo -e "${YELLOW}[7/7] Setting up Sound Trigger HAL...${NC}"
echo -e "${BLUE}Navigating to audio-hal directory...${NC}"
cd vendor/qcom/opensource/audio-hal

echo -e "${BLUE}Cleaning up existing st-hal directories...${NC}"
rm -rf st-hal st-hal-ar st-hal-ar-legacy

echo -e "${BLUE}Cloning st-hal (lineage-22.2)...${NC}"
git clone https://github.com/LineageOS/android_vendor_qcom_opensource_audio-hal_st-hal -b lineage-22.2 st-hal
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ st-hal cloned successfully${NC}"
else
    echo -e "${RED}✗ st-hal clone failed${NC}"
fi

echo -e "${BLUE}Cloning st-hal-ar (lineage-22.2)...${NC}"
git clone https://github.com/LineageOS/android_vendor_qcom_opensource_audio-hal_st-hal-ar.git -b lineage-22.2 st-hal-ar
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ st-hal-ar cloned successfully${NC}"
else
    echo -e "${RED}✗ st-hal-ar clone failed${NC}"
fi

echo -e "${BLUE}Cloning st-hal-ar-legacy (lineage-22.2-legacy)...${NC}"
git clone https://github.com/LineageOS/android_vendor_qcom_opensource_audio-hal_st-hal-ar.git -b lineage-22.2-legacy st-hal-ar-legacy
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ st-hal-ar-legacy cloned successfully${NC}"
else
    echo -e "${RED}✗ st-hal-ar-legacy clone failed${NC}"
fi

echo -e "${BLUE}Returning to build root directory...${NC}"
cd ../../../../

echo ""
echo -e "${CYAN}======================================${NC}"
echo -e "${GREEN}    Nothing Phone (2) Setup Complete!${NC}"
echo -e "${CYAN}======================================${NC}"
echo -e "${PURPLE}You can now run:${NC}"
echo -e "${YELLOW}  source build/envsetup.sh${NC}"
echo -e "${YELLOW}  lunch euclid_Pong-userdebug${NC}"
echo -e "${YELLOW}  m bacon${NC}"
echo -e "${CYAN}======================================${NC}"