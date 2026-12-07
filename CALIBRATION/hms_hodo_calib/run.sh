#/usr/bin/bash
# Each app supports interactive/ noninteractive mode, but only noninteractive mode was used for TW and lambda part
#root -l -b -q 'timewalk_calib_app.C(26138, 0, "vanilla", true, "0", "", 10.0)'
#root -l -b -q 'timewalk_calib_app.C(26490, 0, "vanilla", true, "1", "", 10.0)'
# compareOnly is now true, so it will not update the TW fit. compareOnly=kFALSE can be used as an argument, or one can update timewalk_calib_app.C

# After the calibration, manually update the TW params
for i in {0..4}; do   sed -i 's/hhodo_TWcalib\.param/hhodo_TWcalib_0.param/g' "../../DBASE/COIN/general_${i}.param"; done
for i in {5..81}; do   sed -i 's/hhodo_TWcalib\.param/hhodo_TWcalib_1.param/g' "../../DBASE/COIN/general_${i}.param"; done
for i in {82..99}; do   sed -i 's/hhodo_TWcalib\.param/hhodo_TWcalib_0.param/g' "../../DBASE/COIN/general_${i}.param"; done

### vp calibration  used interactive mode.
##root -l 'vpcalib_app.C(26138, 0, "vanilla", false, "0", "", 10.0)'
#root -l 'vpcalib_app.C(26490, 0, "vanilla", false, "1", "", 10.0)'
#
## After fitting, produce the pdf using the following command. compareOnly is on. (Or, someone can update the code to produce pdf files at one place. Sorry that I didn't!)
#root -l -b -q 'vpcalib_app.C(26138, 0, "vanilla", true, "0", "", 10.0, "", "./vpcalib_qa", "../../PARAM", true, 0.0, false, true, true, true)'
#root -l -b -q 'vpcalib_app.C(26490, 0, "vanilla", true, "1", "", 10.0, "", "./vpcalib_qa", "../../PARAM", true, 0.0, false, true, true, true)'
#
## lambda calibration
#root -l -b -q 'lambda_calib_app.C(26138, "", "0", true, "0", 10.0, 100.0, "", "./lambda_qa", "../../PARAM", "vanilla", true, true, true, false)'
#root -l -b -q 'lambda_calib_app.C(26490, "", "1", true, "1", 10.0, 100.0, "", "./lambda_qa", "../../PARAM", "vanilla", true, true, true, false)'
#
## for comparison only, without updating the parameter file, use the compareOnly flag
#root -l -b -q 'lambda_calib_app.C(26138, "", "0", true, "0", 10.0, 100.0, "", "./lambda_qa", "../../PARAM", "vanilla", true, true, true, true)'
#root -l -b -q 'lambda_calib_app.C(26490, "", "1", true, "1", 10.0, 100.0, "", "./lambda_qa", "../../PARAM", "vanilla", true, true, true, true)'

# After the calibration, manually update the VP params
for i in {0..4}; do   sed -i 's/hhodo_Vpcalib\.param/hhodo_Vpcalib_0\.param/g' "../../DBASE/COIN/general_${i}.param"; done
for i in {5..81}; do   sed -i 's/hhodo_Vpcalib\.param/hhodo_Vpcalib_1\.param/g' "../../DBASE/COIN/general_${i}.param"; done
for i in {82..99}; do   sed -i 's/hhodo_Vpcalib\.param/hhodo_Vpcalib_0\.param/g' "../../DBASE/COIN/general_${i}.param"; done
