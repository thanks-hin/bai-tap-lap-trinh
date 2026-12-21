#include <stdio.h>
#include <ctype.h>
#define ENTER 10
int main()
{
	int ng_am,ph_am,khac;
	char str1,str2;
	printf("Nhap chuoi cac ky tu: ");
	do
	{
		scanf("%c",&str1);
		str2 = toupper(str1);
		
		if (str2 >= 'A' && str2 <= 'Z')
		{
			switch (str2)
			{
				case 'U':
				case 'E':
				case 'O':
				case 'A':
				case 'I': ng_am++; break;
				default: ph_am++; break;
			}
		}
		else if (str2 != 10)
			khac++;
	}
	while (str1 != '\n');
	printf("So ky tu nguyen am: %d",ng_am); printf("\n");
	printf("So ky tu phu am: %d",ph_am); printf("\n");
	printf("So ky tu khac: %d",khac); printf("\n");
}

