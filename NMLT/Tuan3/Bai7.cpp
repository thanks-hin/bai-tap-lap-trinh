#include <stdio.h>
#define g1 15000
#define g2 13500
#define g3 11000

main()
{
	int km; float tien;
	printf("Nhap quang duong di taxi (km): ");
	scanf("%d",&km);
	if (km == 1)
		tien = g1;
		else if (2 <= km && km <= 5)
			tien = g1 + (km - 1)*g2;
			else if (km > 5 && km < 120)
				tien = g1 + 4*g2 + (km - 5)*g3;
				else if (km > 120)
					tien = (g1 + 4*g2 + (km - 5)*g3)*0.9;
	printf("Tien di taxi la: %.f.",tien);
}
