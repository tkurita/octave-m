## -- retval = csv2mat(txtdata)
##     Convert multiline csv txt into a matrix.
##
##  * Inputs *
##    arg1 : 
##
##  * Outputs *
##    output of function
##    
##  * Exmaple *
##
##  See also: 

function retval = csv2mat(txtdata)
  if ! nargin
    print_usage();
    return;
  endif

  lines = strsplit(strtrim(txtdata), "\n");
  mat = cell2mat(csvexplode(lines{1}));
  nrows = length(lines);
  retval = zeros(nrows, length(mat));
  retval(1, :) = mat;
  if (nrows == 1)
    return;
  end
  for n = 2:nrows
    retval(n, :) = cell2mat(csvexplode(lines{n}));
  end
endfunction

%!test
%! func_name(x)
