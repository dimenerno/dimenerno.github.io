# Obsidian/GitHub 스타일 callout을 지원하는 플러그인
#
# 사용법:
#   > [!note] 제목 (생략하면 종류별 기본 제목)
#   > 본문. 여러 문단, 수식, 목록 모두 가능.
#   >
#   > 문단 사이의 빈 줄에도 `>`를 붙여야 하나의 callout으로 묶임.
#
# 접기: [!note]- 는 접힌 상태, [!note]+ 는 펼친 상태로 시작하는 <details>가 됨.
# 종류 이름은 대소문자 구분 없음. 모르는 종류는 note 스타일로 표시됨.
# 기본 제목은 front matter의 lang이 en이면 영어, 아니면 한국어.
#
# 마크다운이 HTML로 변환된 직후(post_convert)에 <blockquote>를 찾아 바꾸므로
# 코드 블록 안의 예시는 건드리지 않음.

module Jekyll
  module Callout
    # 종류 => [스타일, 영어 제목, 한국어 제목]
    TYPES = {
      "note"       => ["note",       "Note",       "노트"],
      "info"       => ["info",       "Info",       "정보"],
      "tip"        => ["tip",        "Tip",        "팁"],
      "hint"       => ["tip",        "Hint",       "힌트"],
      "important"  => ["important",  "Important",  "중요"],
      "warning"    => ["warning",    "Warning",    "주의"],
      "caution"    => ["warning",    "Caution",    "주의"],
      "danger"     => ["danger",     "Danger",     "위험"],
      "error"      => ["danger",     "Error",      "오류"],
      "bug"        => ["danger",     "Bug",        "버그"],
      "question"   => ["question",   "Question",   "질문"],
      "example"    => ["example",    "Example",    "예시"],
      "abstract"   => ["abstract",   "Summary",    "요약"],
      "summary"    => ["abstract",   "Summary",    "요약"],
      "quote"      => ["quote",      "Quote",      "인용"],
      "success"    => ["success",    "Success",    "성공"],
      "todo"       => ["todo",       "To do",      "할 일"],
      # 수학용
      "definition" => ["definition", "Definition", "정의"],
      "theorem"    => ["theorem",    "Theorem",    "정리"],
      "lemma"      => ["theorem",    "Lemma",      "보조정리"],
      "corollary"  => ["theorem",    "Corollary",  "따름정리"],
      "proposition"=> ["theorem",    "Proposition","명제"],
      "proof"      => ["proof",      "Proof",      "증명"],
      "remark"     => ["remark",     "Remark",     "참고"],
      "exercise"   => ["example",    "Exercise",   "연습문제"],
    }.freeze

    OPEN  = "<blockquote>"
    CLOSE = "</blockquote>"
    HEADER = /\A(\s*)<p>\[!([A-Za-z][\w-]*)\]([+-]?)[ \t]*(.*?)(?:<br\s*\/?>)?(\n|<\/p>)/m

    module_function

    def convert(html, lang)
      return html unless html.include?("[!")
      transform(html, lang)
    end

    # <blockquote>를 짝 맞춰 찾고, 안쪽부터 재귀적으로 변환
    def transform(html, lang)
      out = +""
      pos = 0
      while (start = html.index(OPEN, pos))
        finish = matching_close(html, start)
        break unless finish
        out << html[pos...start]
        inner = transform(html[(start + OPEN.length)...finish], lang)
        out << (render(inner, lang) || "#{OPEN}#{inner}#{CLOSE}")
        pos = finish + CLOSE.length
      end
      out << html[pos..]
    end

    def matching_close(html, start)
      depth = 0
      i = start
      while (m = html.match(/<\/?blockquote>/, i))
        depth += m[0] == OPEN ? 1 : -1
        return m.begin(0) if depth.zero?
        i = m.end(0)
      end
      nil
    end

    def render(inner, lang)
      m = inner.match(HEADER)
      return nil unless m

      key = m[2].downcase
      style, en, ko = TYPES[key] || ["note", key.capitalize, key.capitalize]
      fold = m[3]
      title = m[4].strip
      title = (lang == "en" ? en : ko) if title.empty?

      # 제목 줄 뒤에 같은 문단이 이어지면 <p>를 다시 열어줌
      body = m[5] == "\n" ? "<p>#{m.post_match}" : m.post_match
      body = body.sub(/\A\s*<p>\s*<\/p>/, "")

      icon = %(<span class="callout-icon" aria-hidden="true"></span>)
      head = %(#{icon}<span class="callout-title-text">#{title}</span>)
      cls  = %(callout callout-#{style})

      if fold.empty?
        %(<div class="#{cls}" data-callout="#{key}"><div class="callout-title">#{head}</div><div class="callout-content">#{body}</div></div>)
      else
        open = fold == "+" ? " open" : ""
        %(<details class="#{cls}" data-callout="#{key}"#{open}><summary class="callout-title">#{head}</summary><div class="callout-content">#{body}</div></details>)
      end
    end
  end
end

Jekyll::Hooks.register [:documents, :pages], :post_convert do |doc|
  next unless doc.respond_to?(:extname) && %w(.md .markdown).include?(doc.extname)
  lang = doc.data["lang"]
  doc.content = Jekyll::Callout.convert(doc.content, lang)
end
