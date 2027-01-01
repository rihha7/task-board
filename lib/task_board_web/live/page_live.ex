defmodule TaskBoardWeb.PageLive do
  use TaskBoardWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def render(assigns) do
    ~H"""
    <main class="flex-1 w-full flex flex-col items-center justify-center">
      <h1 class="text-6xl font-black">TaskBoard</h1>
      <p class="font-extralight">complete tasks & projects faster with a public board</p>

      <div id="groups" class="mt-[5vh] flex flex-wrap border-white max-[750px]:w-[85vw] max-[673px]:text-sm max-[673px]:gap-x-1 max-[673px]:gap-y-0.5 max-[1050px]:w-[80vw] w-[70vw] items-center justify-center gap-2 font-dm-mono text-[#292f37] font-bold">
        <a href="" class="bg-clip-padding bg-linear-to-r from-(--grad-start) to-(--grad-end) px-4 max-[673px]:px-3 py-1 border-2 border-transparent rounded-full duration-300 transition-colors
        hover:from-[#292f37] hover:to-[#292f37] hover:text-(--grad-start) hover:border-(--grad-start)">atlanta community</a>
        <a href="" class="bg-clip-padding bg-linear-to-r from-(--grad-start) to-(--grad-end) px-4 max-[673px]:px-3 py-1 border-2 border-transparent rounded-full duration-300 transition-colors
        hover:from-[#292f37] hover:to-[#292f37] hover:text-(--grad-start) hover:border-(--grad-start)">project alpha</a>
        <a href="" class="bg-clip-padding bg-linear-to-r from-(--grad-start) to-(--grad-end) px-4 max-[673px]:px-3 py-1 border-2 border-transparent rounded-full duration-300 transition-colors
        hover:from-[#292f37] hover:to-[#292f37] hover:text-(--grad-start) hover:border-(--grad-start)">python study group</a>
        <a href="" class="bg-clip-padding bg-linear-to-r from-(--grad-start) to-(--grad-end) px-4 max-[673px]:px-3 py-1 border-2 border-transparent rounded-full duration-300 transition-colors
        hover:from-[#292f37] hover:to-[#292f37] hover:text-(--grad-start) hover:border-(--grad-start)">hackathon 2026</a>
        <a href="" class="bg-clip-padding bg-linear-to-r from-(--grad-start) to-(--grad-end) px-4 max-[673px]:px-3 py-1 border-2 border-transparent rounded-full duration-300 transition-colors
        hover:from-[#292f37] hover:to-[#292f37] hover:text-(--grad-start) hover:border-(--grad-start)">atlanta community</a>
        <a href="" class="bg-clip-padding bg-linear-to-r from-(--grad-start) to-(--grad-end) px-4 max-[673px]:px-3 py-1 border-2 border-transparent rounded-full duration-300 transition-colors
        hover:from-[#292f37] hover:to-[#292f37] hover:text-(--grad-start) hover:border-(--grad-start)">project alpha</a>
        <a href="" class="bg-clip-padding bg-linear-to-r from-(--grad-start) to-(--grad-end) px-4 max-[673px]:px-3 py-1 border-2 border-transparent rounded-full duration-300 transition-colors
        hover:from-[#292f37] hover:to-[#292f37] hover:text-(--grad-start) hover:border-(--grad-start)">python study group</a>
        <a href="" class="bg-clip-padding bg-linear-to-r from-(--grad-start) to-(--grad-end) px-4 max-[673px]:px-3 py-1 border-2 border-transparent rounded-full duration-300 transition-colors
       hover:from-[#292f37] hover:to-[#292f37] hover:text-(--grad-start) hover:border-(--grad-start)">hackathon decem 2026</a>
      </div>
    </main> 
    """
  end
end
