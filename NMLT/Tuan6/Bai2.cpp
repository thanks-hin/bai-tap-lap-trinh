#include <stdio.h>
#include <math.h>

main()
{
	int n1,n2,n3,n = 100;
	printf("So Armstrong co 3 chu so: \n");
	do
	{
	n3 = n % 10;
	n2 = (n / 10) % 10;
	n1 = n/100;
	if (n == pow(n1,3) + pow(n2,3) + pow(n3,3))
		printf("%d ",n);
		n = n + 1;
	}
	while (n <= 999);

	
}
