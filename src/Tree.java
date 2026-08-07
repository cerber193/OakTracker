public class Tree {
    private String species;
    private int height;
    private int age;
    private static int totalTrees = 0;
    public Tree(String species, int height, int age){
        this.species = species;
        this.height = height;
        this.age = age;
        totalTrees++;
    }
    public String getSpecies(){
        return species;
    }
    public int getHeight(){
        return height;
    }
    public int getAge(){
        return age;
    }
    public void setAge(int age){
        if (age>= 0){
            this.age=age;
        } else {
            System.out.println("Возраст не может быть отрицательным!");
        }
    }
    public void setHeight(int height){
        if ( height>=0 ) {
            this.height = height;
        } else {
            System.out.println("Рост не может быть отрицательным!");
        }
    }
    public void grow(int meters){
        height += meters;
    }
    public void displayInfo(){
        System.out.println("🌳 " + species + " | Возраст: " + age + " лет | Высота: " + height + " м.");
    }
    public static int getTotalTrees() {
        return totalTrees;
    }
}