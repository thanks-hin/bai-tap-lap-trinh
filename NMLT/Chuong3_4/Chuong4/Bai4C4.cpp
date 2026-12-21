#include <stdio.h>
int main()
{
	short thang;
	printf("Nhap thang cua 1 nam bat ky (1~12): ");
	scanf("%hi",&thang);
	switch (thang)
	{
		case 1: case 3: case 5: case 7: case 8:
		case 10: case 12: printf("Thang %hi co 31 ngay.",thang);
		break;
		case 4: case 6: case 9: case 11:
		printf("Thang %hi co 30 ngay.",thang); break;
		case 2: printf("Thang %hi co the co 28 hoac 29 ngay.",thang);
		break;
		default: printf("So da nhap khong hop le");
	}
}

