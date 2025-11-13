
	Feature: Login 
Scenario: Successful Login with Valid Credentials 
	Given User Launch Chrome browser 
	When User opens URL "http://admin-demo.nopcommerce.com/login" 
	And User enters Email as "admin@yourstore.com" and Password as "admin" 
	And Click on Login 
	Then Page Title should be "Dashboard / nopCommerce administration" 
	When User click on Log out link 
	Then Page Title should be "Your store. Login" 
	And close browser 
	
	
	
	
	Feature: login page automation of saucedemoapp
 Scenario: check login with valid credential
    Given user is on login page
    When user enter valid username and password
    And click on login button
    Then user navigate to homepage
    And close the browser
	
	
	
	static WebDriver driver;

@Given("user is on login page")
public void user_is_on_login_page() {
  driver= new ChromeDriver() ;
  driver.manage().timeouts().implicitlyWait(Duration.ofSeconds(30));
  driver.get("https://www.saucedemo.com/v1/");
}
//@When("user enter valid username and password")
@When("user enter valid {string} and {string}")
public void user_enter_valid_and(String string, String string2)
//public void user_enter_valid_username_and_password() 
{
   driver.findElement(By.id("user-name")).sendKeys("standard_user");
   driver.findElement(By.id("password")).sendKeys("secret_sauce");
	
	
}

@And("click on login button")
public void click_on_login_button() {
	 driver.findElement(By.id("login-button")).click();
		
}

@Then("user navigate to homepage")
public void user_navigate_to_homepage() {
    Assert.assertTrue(driver.findElements(By.xpath("//div[@class='app_logo']")).size()>0);
}

@And("close the browser")
public void close_the_browser() {
  driver.quit();
  
  
  
  
  Scenario Outline: Successful Login with Valid Credentials with ddt
	Given User Launch Chrome browser 
	When User opens URL "http://admin-demo.nopcommerce.com/login" 
	And User enters Email as "<email>" and Password as "<password>" 
	And Click on Login 
	Then Page Title should be "Dashboard / nopCommerce administration" 
	When User click on Log out link 
	Then Page Title should be "Your store. Login" 
	And close browser
	
	Examples
	|email| password|
	|test@yourstore.com |admin |
	
	
	
	
	@Then("Page Title should be {string}")
public void page_title_should_be(String expectedTitle) {
	String actualTitle=driver.getTitle();
	//String expectedTitle="Dashboard / nopCommerce administration";
	if(actualTitle.equals(expectedTitle))
	{
		Assert.assertTrue(true);
}else
{
	Assert.assertTrue(false);
}
}
@When("User click on Log out link")
public void user_click_on_log_out_link() {
    loginpg.clickOnLogoutButton();
}
	
	
	
	
	
	
	
	
	
	
	
	
	
////////////Search Customer//////////////////////////
@When("Enter customer EMail")
public void enter_customer_e_mail() {
	SearchCustPg.enterEmailAdd("victoria_victoria@nopCommerce.com");
	log.info("Email address entered");

}

@When("Click on search button")
public void click_on_search_button() {
	SearchCustPg.clickOnSearchButton();
	log.info("Clicked on search button.");

	try {
		Thread.sleep(2000);
	} catch (InterruptedException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
}

@Then("User should found Email in the Search table")
public void user_should_found_email_in_the_search_table() {
	String expectedEmail = "victoria_victoria@nopCommerce.com";

	//   Assert.assertTrue(SearchCustPg.searchCustomerByEmail(expectedEmail));

	if( SearchCustPg.searchCustomerByEmail(expectedEmail) ==true)
	{
		Assert.assertTrue(true);
		log.info("User should found Email in the Search table - passed");

	}
	else {
		log.info("User should found Email in the Search table - passed");
		Assert.assertTrue(false);

	}


}

///////////////search customer by name////////////////////


@When("Enter customer FirstName")
public void enter_customer_first_name() {
	SearchCustPg.enterFirstName("Victoria");
}

@When("Enter customer LastName")
public void enter_customer_last_name() {
	SearchCustPg.enterLastName("Terces");

}

@Then("User should found Name in the Search table")
public void user_should_found_name_in_the_search_table() {
	String expectedName = "Victoria Terces";


	if( SearchCustPg.searchCustomerByName(expectedName) ==true)
	{
		Assert.assertTrue(true);
	}
	else
		Assert.assertTrue(false);

}

//@After
public void teardown(Scenario sc)
{
	System.out.println("Tear Down method executed..");
	if(sc.isFailed()==true)
	{
		//Convert web driver object to TakeScreenshot

		String fileWithPath = "C:\\Users\\prach\\Desktop\\CodeStudio\\CucumberFramework\\Screenshot\\failedScreenshot.png";
		TakesScreenshot scrShot =((TakesScreenshot)driver);

		//Call getScreenshotAs method to create image file
		File SrcFile=scrShot.getScreenshotAs(OutputType.FILE);

		//Move image file to new destination
		File DestFile=new File(fileWithPath);

		//Copy file at destination

		try {
			FileUtils.copyFile(SrcFile, DestFile);
		} catch (IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	driver.quit();
}

@AfterStep
public void addScreenshot(Scenario scenario){

	if(scenario.isFailed())
	{
	final byte[] screenshot = ((TakesScreenshot) driver).getScreenshotAs(OutputType.BYTES);
	//attach image file report(data, media type, name of the attachment)
	scenario.attach(screenshot, "image/png", scenario.getName());
	}
}

/*@After
public void teardown2()
{
	System.out.println("Tear Down method executed..");
	driver.quit();
}*/

/*@BeforeStep
public void beforeStepMethodDemo()
{
	System.out.println("This is before step....");
}


@AfterStep
public void afterStepMethodDemo()
{
	System.out.println("This is after step....");
}*/
	