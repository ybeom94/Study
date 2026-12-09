package Day.Day13;

import javax.swing.*;
import java.awt.*;

public class ControllerPanel extends JPanel
{
    HomePanel homePanel;
    FoodDetailPenal foodDetailPenal;
    FoodFindPenal foodFindPanel;
    JoinPanel joinPanel;

    String currentCard = "";
    String prevCard = "";

    CardLayout cardLayout = new CardLayout();

    public ControllerPanel()
    {
        setLayout(cardLayout);

        homePanel = new HomePanel(this);
        add("HOME", homePanel);

        foodDetailPenal = new FoodDetailPenal(this);
        add("FOODDETAIL", foodDetailPenal);

        foodFindPanel = new FoodFindPenal(this);
        add("FOODFIND", foodFindPanel);

        joinPanel = new JoinPanel(this);
        add("JOIN", joinPanel);
    }

    public void show(String currentCard, String nextCard)
    {
        if (this.currentCard.equals(nextCard))
        {
            return;
        }

        if (currentCard.isEmpty() || currentCard == "")
        {
            currentCard = this.currentCard;
        }

        this.prevCard = currentCard;
        this.currentCard = nextCard;
        cardLayout.show(this, nextCard);
    }

    public void showPrevCard(String currentCard)
    {
        cardLayout.show(this, prevCard);
        this.currentCard = prevCard;
        prevCard = currentCard;
    }
}
