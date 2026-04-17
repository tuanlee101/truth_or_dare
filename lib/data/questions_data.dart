import '../models/card_model.dart';

class QuestionsData {
  static final List<GameCard> truthCards = [
    const GameCard(
      content: 'Lần đầu tiên em nghĩ đến anh/chị theo cách "đặc biệt" là khi nào?',
      type: CardType.truth,
      emoji: '💭',
    ),
    const GameCard(
      content: 'Bộ phận nào trên cơ thể anh/chị mà em thích nhìn nhất?',
      type: CardType.truth,
      emoji: '👀',
    ),
    const GameCard(
      content: 'Em đã từng nghĩ đến việc làm gì với anh/chị mà chưa dám thực hiện?',
      type: CardType.truth,
      emoji: '🔥',
    ),
    const GameCard(
      content: 'Địa điểm "kỳ lạ" nhất mà em muốn thử một lần cùng anh/chị là ở đâu?',
      type: CardType.truth,
      emoji: '🗺️',
    ),
    const GameCard(
      content: 'Em thích nhất là khi anh/chị chạm vào chỗ nào?',
      type: CardType.truth,
      emoji: '✨',
    ),
    const GameCard(
      content: 'Kể về giấc mơ "ngọt ngào" nhất em từng có về anh/chị.',
      type: CardType.truth,
      emoji: '😴',
    ),
    const GameCard(
      content: 'Điều gì khiến em hứng khởi nhất khi ở cạnh anh/chị?',
      type: CardType.truth,
      emoji: '💓',
    ),
    const GameCard(
      content: 'Bộ trang phục nào mà em muốn thấy anh/chị mặc hoặc không mặc?',
      type: CardType.truth,
      emoji: '👗',
    ),
    const GameCard(
      content: 'Em có muốn thử vai trò khác trong mối quan hệ không? Nếu có thì là gì?',
      type: CardType.truth,
      emoji: '🎭',
    ),
    const GameCard(
      content: 'Khoảnh khắc nào anh/chị "sexy" nhất trong mắt em?',
      type: CardType.truth,
      emoji: '😍',
    ),
    const GameCard(
      content: 'Em có điều gì muốn thử nhưng chưa dám nói ra không? Nói thật đi!',
      type: CardType.truth,
      emoji: '🤫',
    ),
    const GameCard(
      content: 'Nhắn tin tình cảm nhất mà em từng gửi cho anh/chị là gì?',
      type: CardType.truth,
      emoji: '💌',
    ),
    const GameCard(
      content: 'Em thích kiểu hôn như thế nào nhất?',
      type: CardType.truth,
      emoji: '💋',
    ),
    const GameCard(
      content: 'Thời điểm nào trong ngày em "thèm" anh/chị nhất?',
      type: CardType.truth,
      emoji: '⏰',
    ),
    const GameCard(
      content: 'Nếu chỉ có hai người trong 24 giờ không bị quấy rầy, em muốn làm gì?',
      type: CardType.truth,
      emoji: '🏠',
    ),
    const GameCard(
      content: 'Em đã bao giờ "xem trộm" anh/chị khi đang ngủ chưa? Cảm giác thế nào?',
      type: CardType.truth,
      emoji: '🌙',
    ),
    const GameCard(
      content: 'Điều gì anh/chị làm khiến em "tan chảy" nhất?',
      type: CardType.truth,
      emoji: '🫠',
    ),
    const GameCard(
      content: 'Em có bao giờ nghĩ đến cảnh lãng mạn nào với anh/chị khi đang làm việc/học không?',
      type: CardType.truth,
      emoji: '😳',
    ),
    const GameCard(
      content: 'Mùi hương nào trên người anh/chị khiến em "điên đảo" nhất?',
      type: CardType.truth,
      emoji: '🌹',
    ),
    const GameCard(
      content: 'Em muốn anh/chị thì thầm điều gì vào tai em?',
      type: CardType.truth,
      emoji: '👂',
    ),
  ];

  static final List<GameCard> dareCards = [
    const GameCard(
      content: 'Hôn đối phương ở vị trí họ chỉ định trong 10 giây.',
      type: CardType.dare,
      emoji: '💋',
    ),
    const GameCard(
      content: 'Massage vai và cổ cho đối phương trong 2 phút.',
      type: CardType.dare,
      emoji: '💆',
    ),
    const GameCard(
      content: 'Thì thầm vào tai đối phương điều bí mật nhất của bạn.',
      type: CardType.dare,
      emoji: '🤫',
    ),
    const GameCard(
      content: 'Nhìn vào mắt đối phương không chớp trong 1 phút.',
      type: CardType.dare,
      emoji: '👁️',
    ),
    const GameCard(
      content: 'Vẽ trái tim bằng môi lên tay đối phương.',
      type: CardType.dare,
      emoji: '❤️',
    ),
    const GameCard(
      content: 'Nhảy điệu sexy nhất bạn biết cho đối phương xem.',
      type: CardType.dare,
      emoji: '💃',
    ),
    const GameCard(
      content: 'Để đối phương cù bạn trong 30 giây mà không được cười.',
      type: CardType.dare,
      emoji: '😂',
    ),
    const GameCard(
      content: 'Hát một đoạn bài tình ca ngọt nhất cho đối phương nghe.',
      type: CardType.dare,
      emoji: '🎵',
    ),
    const GameCard(
      content: 'Nói 5 điều bạn yêu thích nhất về cơ thể đối phương.',
      type: CardType.dare,
      emoji: '😘',
    ),
    const GameCard(
      content: 'Ôm đối phương thật chặt trong 1 phút và không được nói chuyện.',
      type: CardType.dare,
      emoji: '🤗',
    ),
    const GameCard(
      content: 'Cho đối phương bịt mắt và đoán bạn đang chạm vào đâu trên người họ.',
      type: CardType.dare,
      emoji: '🙈',
    ),
    const GameCard(
      content: 'Hôn từ cổ tay lên đến vai đối phương.',
      type: CardType.dare,
      emoji: '💅',
    ),
    const GameCard(
      content: 'Nói câu tỏ tình ngọt ngào nhất bạn có thể nghĩ ra.',
      type: CardType.dare,
      emoji: '💝',
    ),
    const GameCard(
      content: 'Cho đối phương chọn một vị trí để bạn hôn.',
      type: CardType.dare,
      emoji: '🎯',
    ),
    const GameCard(
      content: 'Ngồi vào lòng đối phương trong 3 phút.',
      type: CardType.dare,
      emoji: '🪑',
    ),
    const GameCard(
      content: 'Nhắn tin cho đối phương câu nói tình tứ nhất, dù đang ngồi cạnh nhau.',
      type: CardType.dare,
      emoji: '📱',
    ),
    const GameCard(
      content: 'Để đối phương đặt son môi lên má bạn.',
      type: CardType.dare,
      emoji: '💄',
    ),
    const GameCard(
      content: 'Chơi trò "điêu khắc gia": đối phương được phép tạo dáng cho bạn trong 1 phút.',
      type: CardType.dare,
      emoji: '🗿',
    ),
    const GameCard(
      content: 'Nắm tay đối phương và dẫn họ đi quanh phòng như đang nhảy slow.',
      type: CardType.dare,
      emoji: '🕺',
    ),
    const GameCard(
      content: 'Hôn đối phương theo phong cách điện ảnh lãng mạn nhất.',
      type: CardType.dare,
      emoji: '🎬',
    ),
  ];

  static final List<GameCard> penaltyCards = [
    const GameCard(
      content: 'Uống 1 ly! Phạt vì không dám thành thật.',
      type: CardType.penalty,
      emoji: '🍷',
    ),
    const GameCard(
      content: 'Uống 2 ly liên tiếp! Nhát gan quá rồi đó!',
      type: CardType.penalty,
      emoji: '🥂',
    ),
    const GameCard(
      content: 'Đối phương được hôn bạn 3 lần ở bất kỳ chỗ nào họ muốn.',
      type: CardType.penalty,
      emoji: '😈',
    ),
    const GameCard(
      content: 'Uống 1 ly và cởi bỏ 1 phụ kiện đang mặc.',
      type: CardType.penalty,
      emoji: '🥃',
    ),
    const GameCard(
      content: 'Đối phương được hôn bạn liên tục trong 20 giây.',
      type: CardType.penalty,
      emoji: '💋',
    ),
    const GameCard(
      content: 'Uống 1 ly và massage cho đối phương 5 phút.',
      type: CardType.penalty,
      emoji: '🍸',
    ),
    const GameCard(
      content: 'Bịt mắt và để đối phương "làm điều gì đó" với bạn trong 30 giây.',
      type: CardType.penalty,
      emoji: '🙈',
    ),
    const GameCard(
      content: 'Uống 3 ngụm và thì thầm điều bí mật vào tai đối phương.',
      type: CardType.penalty,
      emoji: '🍾',
    ),
    const GameCard(
      content: 'Đối phương được đặt son môi lên má bạn và giữ nguyên trong 10 phút.',
      type: CardType.penalty,
      emoji: '💄',
    ),
    const GameCard(
      content: 'Uống 1 ly và cho đối phương xem ảnh đẹp nhất trong điện thoại bạn.',
      type: CardType.penalty,
      emoji: '📸',
    ),
    const GameCard(
      content: 'Ngồi vào lòng đối phương và uống 1 ly cùng nhau.',
      type: CardType.penalty,
      emoji: '🥰',
    ),
    const GameCard(
      content: 'Đối phương được phép cù bạn trong 1 phút.',
      type: CardType.penalty,
      emoji: '😂',
    ),
  ];

  static GameCard getRandomTruth() {
    truthCards.shuffle();
    return truthCards.first;
  }

  static GameCard getRandomDare() {
    dareCards.shuffle();
    return dareCards.first;
  }

  static GameCard getRandomPenalty() {
    penaltyCards.shuffle();
    return penaltyCards.first;
  }
}
