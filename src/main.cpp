#include <raylib.h>
const int sw = 900;
const int sh = 900;
int player_sc = 0;
int cpu_sc = 0;

class Ball {
    public:
    int x, y;
    int speedx, speedy;
    int radius;

    void Draw(){
        DrawCircle(x, y, 20, WHITE);
    }

    void Move(){
        x += speedx;
        y += speedy;

        if(x + radius >= GetScreenWidth()){
            speedx *= -1;
            cpu_sc++;
            reset();
        }

        if(x - radius < 0){
            speedx *= -1;
            player_sc++;
            reset();
        }

        if(y + radius >= GetScreenHeight() || y - radius < 0){
            speedy *= -1;
        
        }

        
    }
    void reset(){
        y = GetScreenHeight()/2;
        x = GetScreenWidth()/2;

        int speedchoices[2] = {-1, 1};
        speedx *= speedchoices[GetRandomValue(0, 1)];
        speedy *= speedchoices[GetRandomValue(0, 1)];
    }
};

class playerrec{
    public:
    float x, y;
    int width, length;
    int speedy;

    void Draw(){
        DrawRectangle(x, y, 20, 100, WHITE);
    }
    void Moveup(){
        if(IsKeyDown(KEY_UP)){
    
        if(y < 0){
            y = 0;
        }
        else{
            y -= speedy;
        }
    
    }
    }
    void Movedown(){
        if(IsKeyDown(KEY_DOWN)){

        if(y + length > GetScreenHeight()){
            y = GetScreenHeight() - length;
        }

        else{
            y += speedy;
        }
    }
        
    }
};

class CPU : public playerrec {
        public : 
        void move(int bally){

            if(y + length/2 > bally){
                y -= speedy;
            }

            if(y + length/2 < bally){
                y += speedy;
            }
            if(y < 0){
            y = 0;
        }
            else{
            y -= speedy;
        }
         if(y + length > GetScreenHeight()){
            y = GetScreenHeight() - length;
        }

        else{
            y += speedy;
        }
        }
};

Ball ball;

playerrec player;

CPU cpu;

int main ()
{
    ball.x = sw/2;
    ball.y = sh/2;
    ball.radius = 20;
    ball.speedx = 5;
    ball.speedy = 3;

    cpu.x = 10;
    cpu.y = 400;
    cpu.width = 20;
    cpu.length = 100;
    cpu.speedy = 3;

    player.x = 870;
    player.y = 400;
    player.width = 20;
    player.length = 100;
    player.speedy = 5;

    SetTargetFPS(144);
    InitWindow(sw, sh, "Pong Game");

    while(WindowShouldClose() == false)
    {
        ClearBackground(BLACK);
        BeginDrawing();
        DrawLine(450, 0, 450, 900, WHITE);
        ball.Draw();
        ball.Move();
        player.Draw();
        player.Movedown();
        player.Moveup();
        cpu.Draw();
        cpu.move(ball.y);
        if(CheckCollisionCircleRec(Vector2{ball.x, ball.y}, ball.radius, Rectangle{player.x, player.y, player.width, player.length})){
            ball.speedx *= -1;
        }
        if(CheckCollisionCircleRec(Vector2{ball.x, ball.y}, ball.radius, Rectangle{cpu.x, cpu.y, cpu.width, cpu.length})){
            ball.speedx *= -1;
        }
        DrawText(TextFormat("%i", player_sc), 3*sw/4 + 20, 20, 80, WHITE);
        DrawText(TextFormat("%i", cpu_sc), sw/4 - 20, 20, 80, WHITE);
        
        EndDrawing();
    }

    CloseWindow();
    return 0;
}