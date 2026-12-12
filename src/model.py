class MinimalSource(BaseModel):
    """The MinimalSource model represents a single source of information:"""

    file_path: str
    first_character_index: int
    last_character_index: int


class UnansweredQuestion(BaseModel):
    """The UnansweredQuestion models represent an unanswered question"""

    question_id: str = Field(default_factory=lambda:
    str(uuid.uuid4()))
    question: str


class AnsweredQuestion(UnansweredQuestion):
    """The AnsweredQuestion models represent an answered question"""
    sources: List[MinimalSource]
    answer: str


class RagDataset(BaseModel):
    """The RagDataset model represents a dataset of RAG questions"""

    rag_questions: List[AnsweredQuestion | UnansweredQuestion]


class MinimalSearchResults(BaseModel):
    """The MinimalSearchResults models represent the search results"""
    question_id: str
    question: str
    retrieved_sources: List[MinimalSource]


class MinimalAnswer(MinimalSearchResults):
    """The MinimalAnswer models represent the answer"""
    answer: str


class StudentSearchResults(BaseModel):
    """The StudentSearchResults models represent search results"""
    search_results: List[MinimalSearchResults]
    k: int


class StudentSearchResultsAndAnswer(BaseModel):
    """ The StudentSearchResultsAndAnswer models represent search results with answers"""
    search_results: List[MinimalAnswer]
    k: int
