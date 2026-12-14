package Day.Day16;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.function.Supplier;

/*
    람다식
        - 코드가 간결 / 함수형 프로그래밍
        - 유지보수 편리
        - 컬렉션 처리에 유리

        - 복잡한 코드
        - 디버깅 어려움
        - 예외처리 불편
        - 변수 제약 => 외부변수는 final

        - 익명의 함수
        - 메소드 처리, 매개변수 전달이 가능
        - 코드가 간결
        - 함수형 프로그래밍
        - 규칙이 존재
        - 매개변수안에 데이터형 생략
        - 리턴형 {return a} => {a}
        - 인터페이스로 제작 : 사용자 정의보다는 스트림을 주로 사용
        - 사용 위치
        - 메소드 : 한번만 사용한다, 재사용이 없다
        - 내용이 긴 경우에는 람다식을 사용하지 않는다

    함수형 인터페이스
        Cunsumer : 데이터 소비 / 반환값 없음
        Supplier : 데이터 공급 / 반환값 있음
        Predicate : 조건 검사 / 판단 boolean
        Function : 데이터 변환 / 반환값 있음

*/

@FunctionalInterface
interface Calc
{
    int calc(int a, int b);
    default int sum(int a, int b)
    {
        return a + b;
    }
}


public class Day16
{
    public static void main(String[] args)
    {
        // List<Integer> list = new ArrayList<>(List.of(1, 2, 3, 4, 5, 6, 7, 8, 9, 10));

        // // 기존
        // for (int i : list)
        // {
        //     if (i % 2 == 0)
        //     {
        //         System.out.print(i + " ");
        //     }
        // }

        // // 람다
        // list.stream().filter(x -> x % 2 == 0).forEach(System.out::println);


        // Calc add = (a, b) -> a + b;
        // Calc minus = (a, b) -> a - b;
        // Calc gop = (a, b) -> a * b;
        // Calc div = (a, b) -> a / b;

        // System.out.println(add.calc(10, 20));
        // System.out.println(add.sum(10, 20));
        // System.out.println(minus.calc(100, 20));
        // System.out.println(minus.sum(100, 20));
        // System.out.println(gop.calc(10, 20));
        // System.out.println(gop.sum(10, 20));
        // System.out.println(div.calc(10, 3));
        // System.out.println(div.sum(10, 3));

        // Consumer : 매개변수로 값 전달
        // Consumer<String> c = s -> System.out.println(s);
        // c.accept("Java Lambda");

        // // Supplier : 값을 변환
        // Supplier<Integer> s = () -> 100;
        // System.out.println(s.get());

        // // 값 변환
        // Function<Integer, Integer> f = n -> n * 2;
        // System.out.println(f.apply(10));

        // // 조건 검사
        // Predicate<Integer> p = n -> n >= 60;
        // System.out.println(p.test(80));
        

        // List<String> list = Arrays.asList("박문수", "이순신", "홍길동", "강감찬", "김두한");
        // list.sort(String::compareTo);
        // System.out.println(list);

        // List<Integer> data = Arrays.asList(1, 2, 3, 4, 5, 6, 7);
        // int sum = data.stream().reduce(0, (a, b) -> a + b);
        // System.out.println(sum);

        // List<Integer> list = new ArrayList<>();
        // list.stream().filter(vo -> vo.getEmpno() % 2 == 0).forEach(vo -> )

        // list.stream().sorted(Comparator.comparing(EmpVO::getEname).reversed().forEach(vo -> System.out.println(
        //     vo.getEmpno() + " " +
        //     vo.getEname() + " " +
        //     vo.getJob() + " " +
        //     vo.getHiredate().toString()
        // )));

        /*
            람다식
                - 익명의 함수를 간결하게 표현 : 생성자 안에서 오버라이딩
                - 불필요한 코드 생략 가능
                - 함수형 인터페이스 기반으로 동작

                - (매개변수) -> {실행문}

                - stream 주요 메소드 : 컬렉션을 중심으로
                - list.stream() : 데이터를 읽어 온다
                - .filter(x -> x > 10) : 조건(if)
                - .map(x -> x * 2) : 데이터 변경
                - .sorted() : 정렬
                - .limit(5) : 제한
                - .count() : 갯수
                - .forEach() : 반복
                - .collect() : List로 변환

                - .fatMap() : 여러개의 strean을 연결
                - .groupingby() : GROUP BY
                - .sumingInt() : 합
                - .counting() : COUNT
                - .average() : AVG
                - .max() / min()

                - SQL / Stream
                - WHERE / filter()
                - SELECT / map()
                - JOIN / flatMap() + filter()
                - ORDER BY / sorted()
                - DISTINCT / distinct()
                - GROUP BY / groupingBy()
                - SUM / sumingInt()
                - count / count(), counting()

                - filter : 조건 검색
                - map 원하는 출력 형태로 변환
                - flatMap : 여러개의 list 연결
                - sorted : 정렬
                - forEach : 반복 수행
                - collect : 결과값 수집
        */


    }
}
