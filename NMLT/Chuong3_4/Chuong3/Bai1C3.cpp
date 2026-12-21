#include <stdio.h>
#define gia 5000
main()
{
	int sl; float tongtien;
	printf("Nhap so luong dia DVD: ");
	scanf("%d",&sl);
	tongtien = gia * sl;
	if (sl > 10)
		tongtien = tongtien - tongtien*0.1;
	printf("So tien phai tra: %.f.",tongtien); 
}
