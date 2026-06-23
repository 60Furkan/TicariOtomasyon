using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using System.Data.SqlClient;
using System.Xml;

namespace Ticari_Otomasyon
{
    public partial class FrmAnaSayfa : Form
    {
        public FrmAnaSayfa()
        {
            InitializeComponent();
        }
        sqlbaglantisi bgl = new sqlbaglantisi();

        //stoklar
        void stoklar()
        {
            SqlConnection conn = bgl.baglanti();
            SqlDataAdapter da = new SqlDataAdapter("select UrunAd,Sum(Adet) as 'Adet' from Tbl_Urunler group by UrunAd having sum(adet) <= 20 order by sum(adet)", conn);
            DataTable dt = new DataTable();
            da.Fill(dt);
            gridcontrolstoklar.DataSource = dt;
            conn.Close();
        }

        //ajanda
        void ajanda()
        {
            SqlConnection conn = bgl.baglanti();
            SqlDataAdapter da = new SqlDataAdapter("select top 10 Tarih,Saat,Baslik from Tbl_Notlar order by ID desc ", conn);
            DataTable dt = new DataTable();
            da.Fill(dt);
            gridControlajanda.DataSource = dt;
            conn.Close();
        }

        //firma hareketleri
        void firmahareketleri()
        {
            SqlConnection conn = bgl.baglanti();
            SqlDataAdapter da = new SqlDataAdapter("execute FirmaHareketler2", conn);
            DataTable dt = new DataTable();
            da.Fill(dt);
            gridControlfirmahareket.DataSource = dt;
            conn.Close();
        }

        //fihrist
        void fihrist()
        {
            SqlConnection conn = bgl.baglanti();
            SqlDataAdapter da = new SqlDataAdapter("select Ad,Telefon1 from tbl_Firmalar", conn);
            DataTable dt = new DataTable();
            da.Fill(dt);
            gridControlfihrist.DataSource = dt;
            conn.Close();
        }

        //haberler
        void haberler()
        {
            XmlReader xmloku = new XmlTextReader("http://www.hurriyet.com.tr/rss/anasayfa");
            while (xmloku.Read())
            {
                if (xmloku.Name == "title")
                {
                    listBox1.Items.Add(xmloku.ReadString());
                }
            }
        }
        //döviz kurları
        void doviz()
        {
            try
            {
                XmlDocument xml = new XmlDocument();
                xml.Load("https://www.tcmb.gov.tr/kurlar/today.xml");

                DataTable dt = new DataTable();
                dt.Columns.Add("Kod");
                dt.Columns.Add("İsim");
                dt.Columns.Add("Alış");
                dt.Columns.Add("Satış");

                XmlNodeList currencies = xml.SelectNodes("Tarih_Date/Currency");
                foreach (XmlNode userNode in currencies)
                {
                    string kod = userNode.Attributes["Kod"].Value;
                    string isim = userNode.SelectSingleNode("Isim").InnerText;
                    string alis = userNode.SelectSingleNode("BanknoteBuying").InnerText;
                    string satis = userNode.SelectSingleNode("BanknoteSelling").InnerText;

                    // Bazı kurlarda efektif (banknot) değeri olmayabilir, o zaman döviz (forex) değerini alalım
                    if (string.IsNullOrEmpty(alis)) alis = userNode.SelectSingleNode("ForexBuying").InnerText;
                    if (string.IsNullOrEmpty(satis)) satis = userNode.SelectSingleNode("ForexSelling").InnerText;

                    dt.Rows.Add(kod, isim, alis, satis);
                }

                gridControlDoviz.DataSource = dt;
            }
            catch (Exception ex)
            {
                MessageBox.Show("Döviz bilgileri alınamadı: " + ex.Message);
            }
        }

        DevExpress.XtraGrid.GridControl gridControlDoviz = new DevExpress.XtraGrid.GridControl();
        DevExpress.XtraGrid.Views.Grid.GridView gridViewDoviz = new DevExpress.XtraGrid.Views.Grid.GridView();

        private void FrmAnaSayfa_Load(object sender, EventArgs e)
        {
            // UI Setup for Full Currency Grid
            xtraTabPage1.Controls.Clear(); // Remove existing browser and panels

            gridControlDoviz.Dock = DockStyle.Fill;
            gridControlDoviz.MainView = gridViewDoviz;
            gridControlDoviz.ViewCollection.AddRange(new DevExpress.XtraGrid.Views.Base.BaseView[] { gridViewDoviz });
            gridViewDoviz.GridControl = gridControlDoviz;
            
            // Grid Formatting
            gridViewDoviz.OptionsView.ShowGroupPanel = false;
            gridViewDoviz.OptionsBehavior.Editable = false;
            gridViewDoviz.Appearance.Row.BackColor = Color.FromArgb(255, 255, 192);
            gridViewDoviz.Appearance.Row.BackColor2 = Color.FromArgb(255, 192, 192);

            xtraTabPage1.Controls.Add(gridControlDoviz);

            stoklar();
            ajanda();
            firmahareketleri();
            fihrist();
            haberler();
            doviz();
        }

        private void simpleButton1_Click(object sender, EventArgs e)
        {
            stoklar();
        }

        private void simpleButton2_Click(object sender, EventArgs e)
        {
            ajanda();
        }

        private void simpleButton4_Click(object sender, EventArgs e)
        {
            firmahareketleri();
        }

        private void simpleButton3_Click(object sender, EventArgs e)
        {
            fihrist();
        }
    }
}
