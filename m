Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361217;
	b=fDKNsB9cBiKheHwWo4few4u9XajFNMPN1i3BOESECKwi+dzs3oscKSdD9xhOFgF67ZDR
	 i9OxxvHfOuYGxFteB+3BRe7vsGwvSG3aqQVHBkcAy8NQv1P7dM1XtPXeqXTnXGCADoD2e
	 WZQH2zYuJa55x5y6MqtQx2HJNccCrIzPMnVRZ+LNKOip8INTjIPuj2bSmLKD+PsoFHV6W
	 6WjwRaRrVgGOn1s/bm0ulFk3HReH5oey141fpRDqKOMAJY1K2OUoEzrxPrHTvOcg+hcti
	 ZeQv/ASq1x6RwCcJflVweKydMhQnyv4oCXaWzpOdBPjnUmiERbvEnY9dwlM2XomXPpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n5N5A3wkWnja8McAMMfIUmaTQ173NB6z6sNaaBEqHsE=;
	b=LpH5ydu9XhD3VkO8moTvfYrVafrIGKsVXeS539x/02WBkHhq6iwoWDJ9uoohBY1iWinf
	 EhD2HoBLGNAIeW2HBrTI0QjrcpW6nGSd2vmjLVnxymh+UnbUGElpzqZOD+ejHD1nCvk1g
	 SEPl3DmlIUba7ZJrK/xat2L3Gkws5SdYcsyKm6OaMSDUdRPpVz6aJgzS3pRrjSSJ32swT
	 UFS8cKdJqDf0HQNtGZ1D6b9RpClQx11vLtyoAXwzTP3+arZe5Mq8/3bSFsrDKOff9KRhF
	 z0c3/+ohy95bcNnTfbLNF81LWggeXK0FUlKAlrgGN4+mQoCPOTBYmVWrzvFA9LrgX5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhkwepUE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvg04KWj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B16D606A322
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B16D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhkwepUE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvg04KWj
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7v0wf1811931
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:46:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n5N5A3wkWnja8McAMMfIUmaTQ173NB6z6sNaaBEqHsE=; b=LhkwepUEujhT567B
	iOoomzT6QwS+/Sx89H7ON0yhg8IHi51bqGl2j6P/46gIn0BFNU9gs5N47NdqAk62
	M1HD2TsfnQJ06aZf/ssKHmghJD74BsA2O6MyKT1UFhTlGwzG1oFALOYVxU6CMyKv
	E9cKHr9hN4ZNxX9nOQUoDyR8mkaAnKq/UNj4rGdqyJpBausFtWHCgfnVfZ9XEHY6
	tg0/cZ6rkGATIzAehm7sRNCYT7ftNs22+PF2nl+RAICSyTp++i+RB71qFeqIN5o1
	pH1vyQsO5G7i0s7HlLNc9YxHjr+yCUm9CK9AqoNExompqzKudSfVwMhVjKYQ5CxR
	UYqTiw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp2dnr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:46:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-953c4593a2dso918253685a.0
        for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 00:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798361215; x=1798966015; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n5N5A3wkWnja8McAMMfIUmaTQ173NB6z6sNaaBEqHsE=;
        b=gvg04KWjV7paFMOjwGTghS2SVicWlgGyovUBnFLJljnfV0GfSxw32v9PXPX8A0PDyW
         H+qQGMWGCjV0zBubjgMoj1iVXEQDUHZARS/y2rNwYXnKKt9PdMEICzs9+3G8TDutx6rO
         /mmqhJ4Epgfm4YrDH4HG47llIHzae6WLYXu0yvmRk7YTmDF40+kMvWiw7lxibcE+vfZR
         BCoJbPgbDFpIhgZi+Vycizq7jCbo6RfEPqHthxQI6LoreCp7kqhNCOTOZ6cgZD9/rgJ1
         c9qMn6MByWvFHjaymqRo+9jY2J+nqfwTF0igisNGZuXS1QJpY4FI8LI6VloTzcMIagIu
         0t1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361215; x=1798966015;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n5N5A3wkWnja8McAMMfIUmaTQ173NB6z6sNaaBEqHsE=;
        b=XG3N+F6TfRV8+ery4W+olmXKrt2C78Re0hy0ONNnH9nGdLRjqR/tLtuRjXUtjBnaIW
         R6XnSv1/FdOmKVH5O3ZdeipWw8WTt5NU4BvXgNDkvQuQldC2mqvG+tMqwGG7m1lIcxE8
         +o/LYBr6Nbxrru5l4zyVtiS10CtRaA5XoMjafMBPJKBQYFYUSIqjlqrt7zZBMcM+hj97
         TtZrePys31K9yrFoyCFanzDKcIjnFsS5SpdGPGnMeCPRZQLRdNDtd2lT34o3hIsj3Ian
         wP9UuZS9hOSCFR3Rdtj0GNFJzhf0hVKv8SYhoXk1PTzF5eoll8acXO1F/9NiBDVHQ5kB
         9kIQ==
X-Forwarded-Encrypted: i=1; AL+hErFif7FliTPfKXSvnrfY0BLb2xG//0FwRd5U0KPUZU6SPJCRHbtdTZLOhTaDh8BU9lGMMAm4nfO+9Jh8rhU8gIbn@vger.kernel.org
X-Gm-Message-State: AB4q+uGqyT5eHMh4FkCb31qAUeLS/PeZsEiHK9nbYgjv1BK1MzKb9XfW
	eys9OrRFzbnxjJzjVzJJHIRhFKljiUEDRE3SCvd2seqlHoFEOGK3cwXlZxEgdlSMaOdtLyg0dc+
	T70vE8iIqZf9jyAtKEaQRQOyjFkIqoohCLfxRv9JM4S6og7DSMUy1g9h9HfdLLy6fhteZgKxn
X-Gm-Gg: AZFdTZeBeX/tlAiwhLChDiNl6bVOPyi9YV7dMvQI/6StgpoSgXI4ogz2EwCOS0qF3Z1
	0MfAAEf2FBbj/9EiK3r3h1chDkOBvEPhRlzYtCuPuASOb67AOrbvZ1mUN7lx8QGP8GNGPOXnNpI
	XUv82ENvNjMgoIgXzR1QQujhF2Paq34DA/96N8PLG3SlOXC0OjLrsJCRHR12Mor9YUtWF+I2qp2
	708nH9fnOiATBl9IIViyyZJpaIAtDKn42p6OKxt4+S2R0J2ZQf2/TJTf/j/DPn/l3631jCmUt3S
	VKksXWm9inw2SRqQ42wvV3048Qx/hJ0jA50aJesyV1uZzeEKiMQQtVaI9/ja8Z4UMkw2YfzzB+G
	MdAxMlHO8ajIJ3cP5AsXeT53uDydalpv/c9yYwq8zxYsczxrmRMrkOxYBpTDfyVnsPasDzBICcX
	XnSHO52QyIWhkNgOUX57JZmTjd4O0b0X6k7PB0Jy6XEJmwr1W/VvJlZ3JrHRui6bbojp1MQ1Xm
X-Received: by 2002:a05:620a:17a0:b0:953:9794:2968 with SMTP id af79cd13be357-9562c0f88e5mr3184623085a.46.1798361215201;
        Sun, 27 Dec 2026 00:46:55 -0800 (PST)
X-Received: by 2002:a05:620a:17a0:b0:953:9794:2968 with SMTP id af79cd13be357-9562c0f88e5mr3184620285a.46.1798361214647;
        Sun, 27 Dec 2026 00:46:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17072521fa.25.2026.12.27.00.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:46:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:42:32 +0200
Subject: [PATCH 2/5] dt-bindings: remoteproc: qcom,adsp: Describe the
 SDM845 SLPI IMU clock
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
Message-Id: <20261227-sdm845-imu-clk-v1-2-13d6b5290782@oss.qualcomm.com>
References: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Mike Turquette <mturquette@linaro.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1865;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=sYaIdoLxg7onhm0EhegrUpcYr8owc9/fVPeZWm/VgWM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMNBsnU1Smwc2bkrysVF8K7cTCCFNdRSt6ov7P
 hbOt+Yw6lCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDQbAAKCRCLPIo+Aiko
 1WJlB/9bDdwU9lNcx+JzZiw50sL75m6UEEJHYU4EA+kX3Sb0TPRR8kBk9UvvqqO6O7yE+ABTNR1
 6Cplq8Q11NSNJL15bMVrJOJ8khchuvWu3DPI3iB4ZKvZQCgFqntljaKn3rjgkASPCMzXOZTbSWu
 PD1+UG12bL+BalQDeK008v+SxWWBac8uE7PW4SYPaZVuABowtOt9H6q9hJdoFJb3FLU9Gi2PvbR
 kyfyw+NqFtZzH8XlHFPAe3QFrlLD5QD9FMZ/YpMh18LWyupwNEycdQ8XNmCz5nKRaML0OXuZKLd
 4FzdOUbFyzTEhXjW/bbN+h33uuoxXvs8atLcc90sVTqigA5H
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: TKV5VQtv64TcityzmSFkgU8PX6WH7UPz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX21BS8VUJGa+B
 dF0d1jtUZK+EGHl7ICHFNLCNrF33J5RkaCSaPBnJFlx7Jt/I9h+BzDnAy8nt1jDU1WgNDM7ouk5
 iot2gRgqg55YIaU4bASQNiE7FyL0vhpUiLiL3jhTb5KzFZuUfBSbQbcV0fR7KezHGKbqjNrlo2Y
 tg4Gga2KtQy8c69Ytk8x+byxND/4aQQwpzzfIeAWcLvlIRwp3W80t6s3w9N7NhPJ+FB4/RCRArB
 sUckp22AibJ7DSWUeXviUCux5NqFUG0x+0GdMvoBK9lyXPSrsOpKrYiBy6orDS5BwnpgbqmKKCU
 NJre4oHij7HjykZgr7jsGdbGBoV4PRMLU3IyVewmbMIUfdUWeY2rgp+yGRv5kqS0D3WeJ9Vw9lv
 jh8z+sLdvLUOahcN8sF9lQHwsQCzGd2L2Adsdd47W8P55Nczz8gkXgUg6zTVCCweLiOjMaEyCxJ
 4vdY83+oNsbX0YJ8LPQ==
X-Proofpoint-GUID: TKV5VQtv64TcityzmSFkgU8PX6WH7UPz
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b30d07f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=tgZ1VJ_3aWoJtRNpfxIA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfXwAwKFCwmsfGn
 vPf+OwPQMrX8JI35YnFWCwUkoImP2b4fwRzwIzJeJKVxJIEyjxpx9OYi75X3JjM6E8lWLdiWoRf
 ek6kHtGZ4yRKmM/uJfJejtGAAcvwPO4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270034

The SLPI firmware on SDM845 drives the IMU attached to the sensor
island and always programs it to run from its external CLKIN pin. The
clock for that pin has to come from the application processor: the
firmware cannot enable any GCC general purpose clock itself.

Allow an imu subnode under qcom,sdm845-slpi-pas, describing the clock
fed to the IMU while the SLPI runs and the pin states used to route it
out of the SoC.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/remoteproc/qcom,adsp.yaml  | 26 ++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
index 6cac1f77993b..9efd8f80a02e 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
@@ -82,6 +82,31 @@ properties:
     maxItems: 1
     description: The names of the state bits used for SMP2P output
 
+  imu:
+    type: object
+    description:
+      Inertial measurement unit attached to the sensor low power island and
+      controlled by its firmware. Describes the board resources the IMU
+      needs which the SLPI firmware cannot provide by itself.
+
+    properties:
+      clocks:
+        items:
+          - description: IMU external clock input (CLKIN)
+
+      pinctrl-0: true
+      pinctrl-1: true
+
+      pinctrl-names:
+        items:
+          - const: default
+          - const: sleep
+
+    required:
+      - clocks
+
+    additionalProperties: false
+
 required:
   - compatible
   - memory-region
@@ -161,6 +186,7 @@ allOf:
     else:
       properties:
         cx-supply: false
+        imu: false
 
   - if:
       properties:

-- 
2.47.3

