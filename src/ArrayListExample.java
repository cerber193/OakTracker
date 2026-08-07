import java.util.ArrayList;

public class ArrayListExample {
    public static void main(String[] args) {
        // 1. Создаём список
        ArrayList<String> trees = new ArrayList<>();

        // 2. Добавляем элементы
        trees.add("Дуб");
        trees.add("Сосна");
        trees.add("Берёза");

        System.out.println("Список деревьев:");
        for (String tree : trees) {
            System.out.println("- " + tree);
        }

        // 3. Вставляем в середину
        trees.add(1, "Клён");

        // 4. Удаляем по значению
        trees.remove("Берёза");

        // 5. Выводим с индексами
        System.out.println("\n После изменений:");
        for (int i = 0; i < trees.size(); i++) {
            System.out.println(i + ": " + trees.get(i));
        }

        // 6. Размер списка
        System.out.println("\n Всего деревьев: " + trees.size());

        // 7. Проверка наличия
        if (trees.contains("Дуб")) {
            System.out.println("✅ Дуб есть в списке!");
        }
    }
}