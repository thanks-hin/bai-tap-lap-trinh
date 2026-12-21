#include <stdio.h>
#include <ctype.h>
#include <string.h>

void toCamelCase(char *s) {
	int isCap = 0;
	int i, j = 0;
	for (i = 0; s[i] != '\0'; i++) {
		if (isspace(s[i])) { //neu la khoang trang
			isCap = 1;
		}
		else {
				if (isCap && j > 0) {
				s[j++] = toupper(s[i]);
			}
			else
			{
				s[j++] = tolower(s[i]);
			}
			isCap = 0;
		}
	}
	s[j] = '\0';
}

int main()
{
	char s[255] = "hello world example";
	toCamelCase(s);
	printf("camelCase: %s", s);
}

