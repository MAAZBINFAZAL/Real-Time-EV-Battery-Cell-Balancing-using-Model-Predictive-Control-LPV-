function lin = linearize_cell(xHat,iHat,uHat,Ts,cellParam)
%LINEARIZE_CELL Compatibility wrapper.
lin = linearize_cell_model(xHat,iHat,uHat,Ts,cellParam);
end
