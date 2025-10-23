void main() {
    const char *str = "Welcome to BraydenOS!";
    char *video_memory = (char *)0xb8000;
    for (int i = 0; str[i] != '\0'; i++) {
        video_memory[i * 2] = str[i];
        video_memory[i * 2 + 1] = 0x0A; // Light green on black
    }
    while (1);
}
