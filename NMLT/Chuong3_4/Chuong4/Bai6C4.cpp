#include <stdio.h>

main()
{
	int r,dai,rong,day,cao,lua_chon;
	float dt;
	printf("Nhap 1 de tinh dien tich hinh tron\n");
	printf("Nhap 2 de tinh dien tich hinh chu nhat\n");
	printf("Nhap 3 de tinh dien tich hinh tam giac\n");
	printf("Nhap lua chon cua ban: ");
	scanf("%d", &lua_chon);
	switch (lua_chon)
	{
		case 1:
			printf("Nhap do dai ban kinh: ");
			scanf("%d",&r);
			dt = 3.14159*r*r;
			break;
		case 2:
			printf("Nhap chieu dai: ");
			scanf("%d",&dai);
			printf("Nhap chieu rong: ");
			scanf("%d",&rong);
			dt = dai*rong;
			break;
		case 3:
			printf("Nhap do dai day: ");
			scanf("%d",&day);
			printf("Nhap duong cao: ");
			scanf("%d",&cao);
			dt = 0.5*day*cao; break;
	}
	printf("Dien tich la: %.2f",dt);
}

