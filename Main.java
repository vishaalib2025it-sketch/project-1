public class Main {

    public static void main(String[] args) {

        String url = "jdbc:mysql://localhost:3306/quiz_db";
        String username = "YOUR_MYSQL_USERNAME";
        String password = "YOUR_MYSQL_PASSWORD"; 

        try (
                Scanner sc = new Scanner(System.in);
                Connection con = DriverManager.getConnection(
                        url, username, password
                )
        ) {
            System.out.println("===== QUIZ APPLICATION =====");

            System.out.print("Enter your name: ");
            String name = sc.nextLine();

            String sql = "SELECT * FROM Questions";
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(sql);

            int score = 0;
            int total = 0;

            while (rs.next()) {
                total++;

                System.out.println("\nQuestion " + total + ": "
                        + rs.getString("question_text"));

                System.out.println("A. " + rs.getString("option_a"));
                System.out.println("B. " + rs.getString("option_b"));
                System.out.println("C. " + rs.getString("option_c"));
                System.out.println("D. " + rs.getString("option_d"));

                System.out.print("Enter your answer (A/B/C/D): ");
                String answer = sc.nextLine().trim().toUpperCase();

                String correct = rs.getString("correct_answer")
                        .trim().toUpperCase();

                if (answer.equals(correct)) {
                    System.out.println("Correct answer!");
                    score++;
                } else {
                    System.out.println("Wrong answer!");
                }
            }

            rs.close();
            st.close();

            System.out.println("\n===== QUIZ RESULT =====");
            System.out.println("Student Name: " + name);
            System.out.println("Score: " + score + "/" + total);

            String insert = "INSERT INTO Results "
                    + "(student_name, score, total_questions) "
                    + "VALUES (?, ?, ?)";

            try (PreparedStatement ps = con.prepareStatement(insert)) {
                ps.setString(1, name);
                ps.setInt(2, score);
                ps.setInt(3, total);
                ps.executeUpdate();
            }

            System.out.println("Result saved successfully!");

        } catch (Exception e) {
            System.out.println("Error: " + e.getMessage());
        }
    }
}
