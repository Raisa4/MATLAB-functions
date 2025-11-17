function [G, c] = get_Jacobi_parameters (Link)
  n=size(Link,1);
  %eliminam liniile si coloanele asociate lui win si lose
	G=Link(1:n-2,1:n-2);
  %c devine coloana win
  c=Link(1:n-2,n-1);
end
