function test_linearization()
r=validate_linearization();
assert(r.pass,'Linearization error is too large.');
fprintf('test_linearization: PASS (max error %.3g)\n',max([r.AError r.BError r.CError r.DError]));
end
