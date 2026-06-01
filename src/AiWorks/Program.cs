using Microsoft.Extensions.AI;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.Hosting;
using OpenAI.Chat;

var builder = Host.CreateApplicationBuilder(args);

builder.Configuration
    .AddJsonFile("appsettings.json", optional: true, reloadOnChange: true)
    .AddJsonFile($"appsettings.{builder.Environment.EnvironmentName}.json", optional: true)
    .AddEnvironmentVariables()
    .AddUserSecrets<Program>(optional: true);

var apiKey = builder.Configuration["OpenAI:ApiKey"]
    ?? builder.Configuration["OPENAI_API_KEY"]
    ?? Environment.GetEnvironmentVariable("OPENAI_API_KEY");

var model = builder.Configuration["OpenAI:Model"] ?? "gpt-4o-mini";
var prompt = args.Length > 0
    ? string.Join(' ', args)
    : "Say hello from AiWorks in one short sentence.";

Console.WriteLine("AiWorks — .NET AI sample for Visual Studio");
Console.WriteLine($"Model: {model}");

if (string.IsNullOrWhiteSpace(apiKey))
{
    Console.WriteLine();
    Console.WriteLine("No OpenAI API key configured.");
    Console.WriteLine("Visual Studio: right-click the AiWorks project > Manage User Secrets, then add:");
    Console.WriteLine("  { \"OpenAI\": { \"ApiKey\": \"sk-...\", \"Model\": \"gpt-4o-mini\" } }");
    Console.WriteLine("Or set the OPENAI_API_KEY environment variable.");
    Console.WriteLine();
    Console.WriteLine($"Dry-run prompt: {prompt}");
    return 0;
}

IChatClient chatClient = new ChatClient(model, apiKey).AsIChatClient();

Console.WriteLine($"Prompt: {prompt}");
Console.WriteLine();

var response = await chatClient.GetResponseAsync(prompt);
Console.WriteLine($"Response: {response.Text}");

return 0;

public partial class Program;
