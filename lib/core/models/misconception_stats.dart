class MisconceptionStats {
  int attempted;
  int correct;

  MisconceptionStats({
    this.attempted = 0,
    this.correct = 0,
  });

  double get accuracy {
    if (attempted == 0) return 0;
    return correct / attempted;
  }
}
