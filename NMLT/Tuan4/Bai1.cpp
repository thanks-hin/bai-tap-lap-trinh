#include <stdio.h>
main ()
{
	int i,n[10],tong=0,max; float tb;

	for (i=0; i<10; i++)
	{
		printf("Nhap so nguyen thu %d: ",i+1);
		scanf("%d",&n[i]);
		tong = tong + n[i];
		//if (i == 0 || n[i] > max) max = n[i];
	}
	tb = (float) tong / 10;
	printf("Tong: %d\n TB: %.2f",tong,tb);
}
