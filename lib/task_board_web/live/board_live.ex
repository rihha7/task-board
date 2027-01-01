defmodule TaskBoardWeb.BoardLive do
  use TaskBoardWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def render(assigns) do
    ~H"""
    <main class="flex-1 w-full flex flex-col items-center font-bold space-y-7 text-[0.91rem]">
      <div class="self-start border p-3">
        <button class="p-1.5 rounded-full bg-white/10 cursor-pointer">
          <.light_bulb_icon />
        </button>
      </div>

      <section class="flex items-center gap-x-5">
        <div id="successful-tasks" class="rounded-sm bg-white/10 p-5 pr-13 space-y-1 border-b-[#81E6A3] border-b-4">
          <div class="text-white/50">Succeeded</div>
          <div id="total-successful" class="text-4xl">23</div>
          <div class="flex items-center text-[#81E6A3] space-x-2">
            <p><span id="total-successful">23</span> tasks successfully completed!</p>
            <.check_mark_icon />
          </div>
        </div>


        <div class="rounded-sm bg-white/10 p-5 space-y-1 border-b-[#E77A7A] border-b-4">
          <div class="text-white/50">Failed</div>
          <div id="total-failed" class="text-4xl">3</div>
          <div class="flex items-center space-between space-x-10">
            <div class="flex items-center text-[#E77A7A] space-x-2">
              <p><span id="total-failed">3</span> tasks failed to upload!</p>
              <.failed_icon_red />
            </div>

            <button title="retry all failed" class="bg-[#E6CF81] text-[#292f37] pl-1.75 pr-2 text-sm pb-0.5 pt-px rounded-xs cursor-pointer flex items-center gap-x-1 border-[1.5px] border-[#E6CF81] duration-150 transition-colors hover:bg-[#E6CF81]/5 hover:text-[#E6CF81]">
              <.retry_icon />
              <span>retry</span>
            </button>
          </div>
        </div>
      </section>

      <section class="flex items-center space-x-3">
        <button class="flex items-center space-x-2 border-[1.5px] py-0.5 pl-2.5 pr-0.5 cursor-pointer">
          <.tasks_icon />
          <span>all</span>
          <span id="total" class="select-none border-[1.5px] opacity-70 rounded-xs text-sm ml-1 py-0.5 pl-[4.5px] pr-[3.5px] min-w-6 text-center">49</span>
        </button>


        <button class="flex items-center space-x-2 border-[1.5px] border-[#68D2CB] py-0.5 pl-2.5 pr-0.5 cursor-pointer">
          <.warning_icon />
          <span class="text-[#68D2CB]">pending</span>
          <span id="total-pending" class="select-none border-[1.5px] opacity-70 rounded-xs text-sm ml-1 py-0.5 pl-[4.5px] pr-[3.5px] min-w-6 text-center">3</span>
        </button>


        <button class="flex items-center space-x-2 border-[1.5px] border-[#E77A7A] py-0.5 pl-2.5 pr-0.5 cursor-pointer">
          <.failed_icon_white />
          <span class="text-[#E77A7A]">failed</span>
          <span id="total-failed" class="select-none border-[1.5px] opacity-70 rounded-xs text-sm ml-1 py-0.5 pl-[4.5px] pr-[3.5px] min-w-6 text-center">3</span>
        </button>


        <button class="flex items-center space-x-2 border-[1.5px] border-[#E6CF81] py-0.5 pl-2.5 pr-0.5 cursor-pointer">
          <.notify_icon /> <% # lavender: A791F2 %>
          <span class="text-[#E6CF81]">available</span>
          <span id="total-available" class="select-none border-[1.5px] opacity-70 rounded-xs text-sm ml-1 py-0.5 pl-[4.5px] pr-[3.5px] min-w-6 text-center">10</span>
        </button>


        <button class="flex items-center space-x-2 border-[1.5px] border-[#F2966E] py-0.5 pl-2.5 pr-0.5 cursor-pointer">
          <.not_allowed_icon />
          <span class="text-[#F2966E]">in progress</span>
          <span id="total-in-progress" class="select-none border-[1.5px] opacity-70 rounded-xs text-sm ml-1 py-0.5 pl-[4.5px] pr-[3.5px] min-w-6 text-center">10</span>
        </button>


        <button class="flex items-center space-x-2 border-[1.5px] border-[#81E6A3] py-0.5 pl-2.5 pr-0.5 cursor-pointer">
          <.tasks_completed_icon />
          <span class="text-[#81E6A3]">completed</span>
          <span id="total-completed" class="select-none border-[1.5px] opacity-70 rounded-xs text-sm ml-1 py-0.5 pl-[4.5px] pr-[3.5px] min-w-6 text-center">23</span>
        </button>
      </section>
    </main>
    """
  end
end
