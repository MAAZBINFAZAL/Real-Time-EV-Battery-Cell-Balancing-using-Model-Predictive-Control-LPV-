function test_ftp_profile_structure()
%TEST_FTP_PROFILE_STRUCTURE Verify the reconstructed FTP base-cycle layout.

cfg = paper_parameters('ftp','none',5,false);
cfg.ftp.maxSteps = 3000;
cfg.ftp.includeTenMinuteSoak = true;
profile = ftp_cycle(cfg);
assert(profile.baseTime_s(end) > 2400, ...
    'FTP base cycle should include the approximately 600 s soak.');
soak = profile.baseSpeed_mps(1374:1973);
assert(max(abs(soak)) < 1e-12, ...
    'Inserted ten-minute soak must have zero vehicle speed.');
fprintf('test_ftp_profile_structure: PASS\n');
end
