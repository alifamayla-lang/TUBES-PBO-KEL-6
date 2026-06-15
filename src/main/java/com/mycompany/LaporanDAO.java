package com.mycompany;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class LaporanDAO {

    public String generateIdLaporan() {
        String sql = "SELECT id_laporan FROM laporan " +
                     "ORDER BY CAST(SUBSTRING(id_laporan, 3) AS UNSIGNED) DESC LIMIT 1";

        try (
            Connection conn = DatabaseConnection.getConnection();
            PreparedStatement pst = conn.prepareStatement(sql);
            ResultSet rs = pst.executeQuery()
        ) {

            if (rs.next()) {
                String lastId = rs.getString("id_laporan"); // contoh LP1
                int nomor = Integer.parseInt(lastId.substring(2)); // ambil angka 1
                return "LP" + (nomor + 1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return "LP1";
    }

    public boolean simpanLaporan(
            String id,
            String nama,
            String jenis,
            String lokasi,
            String deskripsi) {

        String sql =
                "INSERT INTO laporan " +
                "(id_laporan,nama_pelapor,jenis_insiden,lokasi,deskripsi) " +
                "VALUES (?,?,?,?,?)";

        try (
                Connection conn = DatabaseConnection.getConnection();
                PreparedStatement pst = conn.prepareStatement(sql)
        ) {

            pst.setString(1, id);
            pst.setString(2, nama);
            pst.setString(3, jenis);
            pst.setString(4, lokasi);
            pst.setString(5, deskripsi);

            pst.executeUpdate();
            return true;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}