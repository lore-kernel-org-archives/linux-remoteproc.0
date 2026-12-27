Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360314;
	b=keuqcSqqtytI8RuaiTb0W1LPdkKDPuLElr+z3mz3abvFHoN2zZBx2FJzAYsdaRHyg7Qn
	 CU6sBPlm21teA/o1kK4Lgfxoqa7XkJYeC5e5DJArqic21WhcmJL5v3Qb/7hPmLSS4YAl5
	 qkQingskrncZjPN4HMgCgGv6dO/YcIMC+tbpVZeYZLulQ3ibcVq28haT+gEVu+y2vqSFk
	 cnsu7RMWym0RIWCpgMwGde/B/Vwroflj3JhsTtFwnPiTcBNm2t0SRvYXbgfLFLyo63Npl
	 zAfQxhxpy0tIL8zkXlWndsSc0ulto6XvnGBJ6b2TOp5nVcmTG/d9yVIsAT17xtBz/yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=;
	b=bTHUbgtM+qEhqBB0xg/BDRbpgpaNr34vPErS7QFWu9978yPnjywXfetry5pW/wYaeuC7
	 g351qxNSGn3imC7dISaZHkw8OJzBcUHK67f6E8dSmJ644fV6XewAZwOx5Si1CsVIUCK5n
	 9e7aBbBQxMlZWbWhOxsMTGKCcFqKYyOfDf8ctLcQkq9h5VA39oBQFpL50nbdc9k/AX7dZ
	 PfxEahSyCANwHRhXayVVVvtyfE3iWbfSRPLKo+kw1/xKMPHcp7mRjRRuvAfY8d+eeN+MN
	 C1cddyMWD0S5rZibW4cI3QrJbm7LyyBlZUKNiOZSxnK0Ju9/T5INVVxgrKoz4xQ4r8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="U6g/On/E";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ty+8f1Cw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135DE606A31F
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 135DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U6g/On/E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ty+8f1Cw
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7uwRS1555656
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:31:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=; b=U6g/On/Erd96GsPp
	EDA7gZfZafNIRafLIOwUKXUSKfNDR2hwXYqSJ1+1+2AXMpqMLQnMHYDBS9JM1vlo
	+4l59woRoj25SR6cNiDYyqxQvIjgnFdOm6+dI6hG1OeIV7JprwtVwdgfkSxYGBHt
	b5Pcgn2tW6Jp4tSCokmAc4wuRawRoleqSP/2WZoC6tDfEVFAu7OS3QSwC7TEEsOW
	FpjuqJp6aXfoLERpscDhC/sVFV3c+38ZJ17ZwIyRQ3fbHHC8oP+eHEnD70JZAjxe
	vp4jUgRAYPJ9GuyzRdzUxoNiKuRsY9YrbRuqcLSAJ93CKNMSzWYwoO/FKIUAneK2
	b6/L4A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns25fx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:31:51 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95452706a02so510066485a.2
        for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 00:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360311; x=1798965111; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=;
        b=Ty+8f1Cwu8jsHeL68WiC/ig4KzN7WCe3IKAOmwxMx7s2A1pJ9wEDr+A3Ixz49F4TG8
         /PpKtOr7kGhqIdwWe586Qg9czeON5PT8PovTZekZN5E+xGBVwJuhvLzH7j1dghrjZXGT
         Ke2F+gL3fUx+FvTI4XCdODgn0wn6VOc4MU3kckc6uj+gtswkHWt4Ws0hufIZkZ2yR9VI
         g+8RjGVAxQhq1sKlXdMgWhuz5LkH8/aSItVset9ohF13jsupCJBa3Xy+31ZyEwefuqMS
         I23V3u0wxoMgYa1kyrB87XzCpejkx72oPixKyJ42FjIKLvqlrUZajwQhqdhwxy+aB2PO
         gctw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360311; x=1798965111;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=;
        b=Kc2LsLpP7DH6aKjdnRGcZjDwAVYgvZPiGbagaeJMqa+Zc4wagF9VLCj80lqs8w+5fn
         5vjGygknV69Q+Rx/v1boetmcVc+LIKq7obwOHRsgpg9FtIpODmL2efAt6//VpvKC4H90
         LVcGUDcHQp0dj95gqTSISBz3yrlFCQaX3dHqE8WloFhuzaB6X6hmS07NYqVAuA3Zg7OL
         DOjAM81rHm71FdYvdEeCFh/7Rmno+veO+1Q9HwaO2HhzkS1ICSNuAmj4+pVAYoOp4qEc
         hJrfA8d/NOEaM9/KrNRSJYo9R24vAqo8lQ6AzWyxZKwEM7JuCVJAMrCyorU/MXAowtvc
         E5rQ==
X-Forwarded-Encrypted: i=1; AL+hErH2yKsbKFGUuArgD/Cz8jTqz9vWsfIMiG6IZVMoTv/N5Lw4MgcAtzt8X7WA3woRDHVpCI4AS1bopnZaDLTEtuZs@vger.kernel.org
X-Gm-Message-State: AB4q+uFagp7lod8TkXT0mQSPty7igYtBYwRXtxL496xQQ7ttaHYl7TE+
	wcfHoM9ZA83gyoXiDZ+Nb8+7gGdHpwI1rm5lp9WV8ottS/WfKujayEGgjVwb1Vx4mHiZRhdHzJW
	0taPVF/TesvSOXayjb58htQuTZNCOAMk+LJM4u15b5y4hONK3RhAiNpFBfYtrVNZBGcDtR0qb
X-Gm-Gg: AZFdTZfjpgnuNN3EJk3zAOuvXXb4ocWSAmS6stZ6q0Tdb/2Cj8TEB9RrJrS/o2obwoC
	Kc6JC6mKdE75Hwug/ru/TwPlbZ+1p72nGGUSAl6U3IYzgVUyMj7S4rqUSJvpFG3UVCzBojdv79z
	JHrJCBBUcnuNY9t+33iJ7nAmEP6oefE9nqLIFBC7xomx3JNhHggLy19tgi4ivWf5OecOu+/CP4g
	n/PoR0vmnFiyfQ2njVBcylFM8+DZXoFXYUZnr0GN/2t6T/mXfQfpvdPlLBqS+G9+awOBMGxgt22
	qYDe0rO2ra/KLzg5OJax4HiF5fSXRnuUWrYKO9jDtTxApBy7/ZWxtNI/8x5w6mOM7MIOsQI5K+F
	8SKJc9py8r31f6JM/dqayqr44Bs22ODpnYnV/YR+0bRxYMpXD7JqyW4hxzTQEaNBwO0mvefaqb/
	nSSpg2hWsgTHRu8MGGQ9sUXSPp3rQbht1OC7amvI55C20tsWLUCnBb4le/RfJ1SCFRTeluVcIx
X-Received: by 2002:a05:620a:8e09:b0:94c:b159:dd2c with SMTP id af79cd13be357-9562d655c8fmr2331801385a.81.1798360310905;
        Sun, 27 Dec 2026 00:31:50 -0800 (PST)
X-Received: by 2002:a05:620a:8e09:b0:94c:b159:dd2c with SMTP id af79cd13be357-9562d655c8fmr2331798985a.81.1798360310484;
        Sun, 27 Dec 2026 00:31:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:21 +0200
Subject: [PATCH v3 3/5] dt-bindings: remoteproc: qcom,sm8150-pas: Add
 SM8150 fallback for SC8180X SLPI
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sdm845-slpi-v3-3-7c8e1e575302@oss.qualcomm.com>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2379;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=f2+IhgIotBmtUgu1wwhX2iNWpBt5rFrRTRhtT5mNPeE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzfEJnMX0kf/+PPUshwMMOMWCfnYJ+UasI7i
 4emz6t+EUuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM3wAKCRCLPIo+Aiko
 1bfVB/4nBeYQ5C24JPEIsOU4j9bB3/SXtYgNvnpZMEoD2+o94CiV6SORCJoZwiICiMeumfRm5UY
 9N11fbRpuH1A/G1JCI110q7z50tOzmXNu14AwSXNHgGi/kuYNipW/OpuVYK9jOoDagst1mgCK2R
 0pWPjUN0CPcEz+9TFCdMmR/jPy9dQa50mfS19KUN3ue/ofMb0dYv0AOEr3c5DdRFIsYTGRbE+p+
 36sVJX/7s3OHEv6k+jZmyuLQdgyn3FZQuR02mL9fC1RMMtMScKWW71+tiMoJ6nx6/hmCBknNKLi
 0Be1dlf/KjOAKzSQ2cpg79tct6KjnwVLZ+mJ+9Fwuo8kIfjp
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX3I8IDU3+Auoh
 +Ago68kYhNNPU7JS7mFn7FhAdnCV3HTYrXPaA02z7eEOHzd7bKKuQumYESuB+zI6wajcDsFeAYU
 Ar5WhonnNtyToTOI3K204mAfNQvmwZE=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b30ccf7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=f63-u-qYtE3WLQOrUl8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: Fr2M-2TQ6siwN0jvMew-Evbd6BHrWhk2
X-Proofpoint-ORIG-GUID: Fr2M-2TQ6siwN0jvMew-Evbd6BHrWhk2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX/WPsTReypEXF
 gvRIOOyaoTqNF6k8oJrOddlVgJsdgkI11X9DMNvrdDSZW0mlM/+yjKUWIf2A0zheuISfKRF4kCY
 lEMkmKXLmbtuedg1B5yZEnxye15FuiEHQuIKjvx0AgfVxI5pIEj4G9A5zSzZZYJPXqtLrpamhkA
 6LzysC7Uo+QvitneEulyRSp/C0dY1tqVnGE+sBD76Z4UY51+02lEEOfdd8JDsa8UpMNjg9AFjto
 5C0FxmH2i/+6Jcq3aJ/0zuaFZknB4ACyM+geQV5A69Ddmkk3fzIkMoBhVKL+ETD4QyBDqO9qEHf
 pUsoaV5wfIer7FOx5gUvGAJv+vTYipHLCaFzf36RhVf0TJXA/ICjZY6uFHBw2BUlzKNcjLMeIfr
 gwodVhB6mSRntwlC6QLnSifyCIge7NBz++eJL6psYK3Iw4uKYwj9w0RAWpq9JYgxNP85c1AkES4
 vBBy06SKZB+REIBGIIA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033

The SC8180X SLPI compatible is documented on its own, but nothing uses
it, and the SLPI has the same PAS interface as on SM8150: the same PAS
ID, power domains, interrupts and crash reason item. Make
qcom,sm8150-slpi-pas its fallback, so that the remoteproc driver doesn't
need a separate match entry. With no users of the standalone compatible,
this doesn't break the ABI.

The conditional for the LCX and LMX power domains matched the
compatible as a whole, so wrap it in contains to keep checking the
SC8180X SLPI, and drop the SC8180X SLPI entries the fallback now
covers.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml  | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
index 5a7c5f8c92d1..246795a733ce 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
@@ -24,10 +24,13 @@ properties:
           - enum:
               - qcom,qcs615-cdsp-pas
           - const: qcom,sm8150-cdsp-pas
+      - items:
+          - enum:
+              - qcom,sc8180x-slpi-pas
+          - const: qcom,sm8150-slpi-pas
       - enum:
           - qcom,sc8180x-adsp-pas
           - qcom,sc8180x-cdsp-pas
-          - qcom,sc8180x-slpi-pas
           - qcom,sm8150-adsp-pas
           - qcom,sm8150-cdsp-pas
           - qcom,sm8150-mpss-pas
@@ -103,7 +106,6 @@ allOf:
             enum:
               - qcom,sc8180x-adsp-pas
               - qcom,sc8180x-cdsp-pas
-              - qcom,sc8180x-slpi-pas
               - qcom,sm8150-adsp-pas
               - qcom,sm8150-cdsp-pas
               - qcom,sm8150-slpi-pas
@@ -162,11 +164,11 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,sc8180x-slpi-pas
-            - qcom,sm8150-slpi-pas
-            - qcom,sm8250-adsp-pas
-            - qcom,sm8250-slpi-pas
+          contains:
+            enum:
+              - qcom,sm8150-slpi-pas
+              - qcom,sm8250-adsp-pas
+              - qcom,sm8250-slpi-pas
     then:
       properties:
         power-domains:

-- 
2.47.3

