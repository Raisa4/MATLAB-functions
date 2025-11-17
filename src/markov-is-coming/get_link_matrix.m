function [Link] = get_link_matrix (Labyrinth)
	Adj = get_adjacency_matrix(Labyrinth);
  n=size(Adj,1);
  Link=Adj;
  for i=1:n
    %cate drumuri pleaca din nod atati vecini are
    vecini=sum(Adj(i,:)==1);
    if vecini>0
      Link(i,:)=Adj(i,:)/vecini;
    endif
  endfor
end
