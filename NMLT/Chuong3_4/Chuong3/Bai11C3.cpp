#include <stdio.h>
#define gia1 950
#define gia2 1250
#define gia3 1350
#define gia4 1550
int main()
{
	int so_kw,tien;
	printf("Nhap so dien: ");
	scanf("%d",&so_kw);
	if (so_kw <= 100)
		tien = so_kw*gia1;
	else if (so_kw > 100 && so_kw <= 150)
		tien = (so_kw - 100)*gia2 + 100*gia1;
	else if (so_kw > 150 && so_kw <= 200)
		tien = (so_kw - 150)*gia3 + 100*gia1 + 50*gia2;
	else if (so_kw > 200)
		tien = (so_kw - 200)*gia4 + 100*gia1 + 50*gia2 + 50*gia3;
	printf("So tien dien hang thang: %d",tien);
}

