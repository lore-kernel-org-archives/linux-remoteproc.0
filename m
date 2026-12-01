Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108533;
	b=s43se9Y/ucCRXOWuBhse+FIGY9AKaLqPdS/7t+ucVLhUIa/ELsaBFPDFghO2E9qDQGeA
	 n5QiQJWA0UW7c0Zg8R/b44DK4MHGAj1RebLxLi1f34y0fLHCaQ5aUxImwAZ2j1ptaY6Ms
	 qnVJ09VJ+YB7ICGLcVLtOTP2yXbkmgiRIjn2QH2LLEvUjS9FKDEyf7rZiOPjaFVGbH6n/
	 wJGkp2YcgVfbBNBtU7ds+4UNjJi7meA/lLhAqgCHCJ8BLiMYZ2chIvLKMSlKjDvVK2pAv
	 RulCGKNIVzP8veusEB4BwXUyUlf+m0Y1/oCHb5yvsp9t6dIO0mDyoli94I/3jORdBnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eXV5hQzho7vSTHrwnFPeKM/ZEfgjhn/he+uH1IoZ6vI=;
	b=49GNh6MHPjor52vykqmjVQ51dHzlb4LK3MNEF+3HGVdBbzJMvGSzbYn7Dj068EwjX3jR
	 6jll1DljtCcvN228UhQBoAzjcnapFgOm8FNwynuDGaA0BUfBqLh18XOTISBK2mjiOCl83
	 88cuTkEYw0SkoRcl/7qaWACaeBg+VOnFkomgLSsfSyJ92puGMRKE8/FZz5onCdw+7hGLt
	 YMUaEqbpvjQfRithrRVBjn/upOSDTqH0/bvyZba6RxtryFnWeZ4pMN9L2D3a0bDboFiSJ
	 ZRxIj3NhRbrV8LQkViYx0wupZhsJOi2V2T6grMuC7qCIMYpHUXvFNxKoRKthXkj0sQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RIWksqwx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPFkR8f4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0068D606A331
	for <linux-remoteproc@vger.kernel.org>; Tue,  1 Dec 2026 07:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0068D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RIWksqwx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPFkR8f4
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12KwWC2580270
	for <linux-remoteproc@vger.kernel.org>; Tue, 1 Dec 2026 07:02:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=eXV5hQzho7v
	STHrwnFPeKM/ZEfgjhn/he+uH1IoZ6vI=; b=RIWksqwx9U5NrdBzb27MD6BK3Ui
	FBe2wY+PS6a2pPNOVlMlOXKH1enk8C4eKs/fDg/bMDTN17bWuAtypvf54s2i338W
	c62JvIHG0nCHNDeQV22aJ4/RydlsLtqky6u/fg7cN7aP9kd+gC3W6wWt0sXmbccy
	3BAsOYDdLEKe/7h6XoZSJ6THjrY41A+jmtRLNe1PZ909z2gP3mqktaIokXVq+GsM
	YECpyJOt9wmZUXNUtSDin6kz5eatNkrB0j15DAhWjACTC0ARP41CBGmPF2YI5PcQ
	Wyxl9c+9aDv9K79rgOtnIEaRagw3m75KsWMSbCyzkAngFOr7o7SCZQKi12w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3k379-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 01 Dec 2026 07:02:11 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f02c63901aso103987845ad.3
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 23:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108531; x=1796713331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eXV5hQzho7vSTHrwnFPeKM/ZEfgjhn/he+uH1IoZ6vI=;
        b=QPFkR8f4KtaGrBjD+OcqJQ9qHH9xLcfeKK8p6SDIfEYOD4GFgtAIRfEZRJG1idS82Z
         MYAGKqoN6khlYc8/BguCZjxjjZAdIo+ADuhs+Rw8f+9f3drcHTp08oRbG0JC+HE+Nq5R
         Vz5MbpGHo+PwG4UtAOrJUU/9xxpQfNlhj/0rHF8LF/sR3Lg6h2mv6e2SEScnYC6ZsAW3
         3ZZvCsFk0msI1DAABmucf9bnzHgNTAuQGa7tDajlclTlvZZ19swHbfxIjNnGOyMriWxD
         4cbUDsvIkuqU70/mBpPHSa4q29PTj+P0CKDU8g1Emrla1S+O+EohMUQ0th/qN7tO/p5c
         XdIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108531; x=1796713331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eXV5hQzho7vSTHrwnFPeKM/ZEfgjhn/he+uH1IoZ6vI=;
        b=mZgHFbmyEtTR+tyZTJKec7GvGslfwvLCO3cpLmAm5XMyR/VJ2uW9bMEjACU6TPhJ22
         rJCtLYe0BVQ4Z34+FrXgsN3zAT1hu2doJVLMQLFryTRQAuwts7Ryvxomn/x73sCyxVLH
         Xk2l3t/US29Bkc3FjQWq99kKlDe3mbx4O56k6P5vxJmBOJqFZ00tpnl4ZUDZenDK9Cbt
         ndk+7MaDKkQ4Pud28/O10nulbUwFYQuTyk//SSRzkqV8IfW3zX8lvam5FqZDHMEOhh1d
         XzFPHnYneNMUo+o4jCYf/tuoCwi0hwKewcets2qa+pzC37mPr4KTWagcIhVWP620fpV2
         /U0Q==
X-Forwarded-Encrypted: i=1; AL+hErFQkzGnHEFDm3z6HLN9pPfjOxeJky1R0wAl7+IE0V9L5ucbHF/AgW1W3LZGfoEyxafyXADQTUmFzTN9vbGvR4U8@vger.kernel.org
X-Gm-Message-State: APuU4Z9G4TrFRUZVZvC0wzGi2r642xl0Hija3LVXp5gm2Br9CK5vFkK7
	H+yvKEF3++5ZgWRa7ckHLpIorCPNyIL0WO1ZX/5dL6D3gfq2C3ExWp/Yhl+bDy2deGUptnZUZEs
	tuOprfvu/tqEJJByX2KrbfwGQjPhWHIu9ANTRDDJkeQe4Jd1V4s8+hSGccb7mCwjfHcrLUwF1
X-Gm-Gg: AZFdTZd10xolc9CDLzPcYXID6FRkyj/w7z+2hpALKiA99aaiCtuPr2+QyyTMG8gP97d
	1yF1hNlZcktjOOJicvu3/bdF8ISI/hNMOK6jOrDxIyvaI63xzXpYUDmJTnvkznk+9ZvEpk931Qh
	VlyS282sLKeRUz2D4Tnv0ZHCjokBSsb+wshD6+NPyNBn2dWhucSec9UcyBMwsRp1iiszUX+MmOk
	0Q51Pe2pg5s560CWuQ6xSUV/PODG+rmKfSWM4H5i6hngvD3YTwaLSYogZde3MO1IoUhtYS+Fbz4
	vaeB8F3N0yAl9n6Hjw1fLtTVq0Ha8ZZObah+Ux0DU1F3FZ0P3V+jPOndJR6ma3akOSWqKJ0IXol
	3VXV/B2G8kiJb3s4v0uoQ/JvXBHtoh/z4iIQJupnlV5U5cP8pYLns0sJq73gZTEktNW0BfVVQBf
	ztLWEHI/Ji8TfVWc2MOoKkOFRYOvrWNqA2
X-Received: by 2002:a17:902:ce82:b0:2ed:69b:9e76 with SMTP id d9443c01a7336-2f03f1a1aaemr384849885ad.28.1796108530723;
        Mon, 30 Nov 2026 23:02:10 -0800 (PST)
X-Received: by 2002:a17:902:ce82:b0:2ed:69b:9e76 with SMTP id d9443c01a7336-2f03f1a1aaemr384849595ad.28.1796108530260;
        Mon, 30 Nov 2026 23:02:10 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:10 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 2/8] remoteproc: Add cluster field to struct rproc
Date: Tue,  1 Dec 2026 15:01:31 +0800
Message-ID: <20261201070137.360878-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
References: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: YaVWw1r-WVnXnjNswO629ru7mkghu4Or
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX8fidCj4POhUx
 zLji9tT9vq9lN12C57x+OcnrzHBj/AncA0fuWFifEygIsQPVBCOORY2jB4oZ16wfzPovV+X08zE
 ThBeBYEiiXskO9+z2T7bDo5KGZVZUOdyhTJIz6kvM0FEa0urwUj+K1YCndii5fUU6TN5NgGqvHF
 a4yDqJNtp7Sd4kWrm4PXbXowvZw1OUCY8E0ObLqIIILLuFE4NPtY09QOLS/qWsIEYo2c977Anak
 5tiagHk2fp95LL37kCEO3LnrqU2kOlKStjCMGBNFySEZAlazEcB6N9nK4j76hU6Z0vfSmDjNmyZ
 syoI2hjlCff3qgzXAt4Ng8xC9kx7zuOd0eMoBkpORk8jf9rf9poT2SQWP6O1Y8oYghJjCi+IANu
 HEmr7axYomtt2tXwE1YJJW+xR/pAlXew57klXWAEa3pZHXn3pJh4g66jxEL+yhYw3Ig3M1tTa3p
 rl11Z2WqVczUsweY+HQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfXwXqdkUCfPz7B
 c+3W5Cc8EPPty+ESh/iTg75K25PFIRylDcbTwqG2OBDtWno6nX2rY4wgDbdM2X+xlbEihNIz/vR
 RmUylhIasNO9xGGy01JTEKNt7f/Pd78=
X-Proofpoint-GUID: YaVWw1r-WVnXnjNswO629ru7mkghu4Or
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e70f3 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=wfuvY1oYJVSYwsIiQWQA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1011 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010027

Some Qualcomm SoCs group multiple remote processors into a cluster
(e.g. Nord's ADSP0/1/2, which share HPASS-domain PLLs, AG_NOC, RSCp
and other resources owned by ADSP0). Firmware on these clusters cannot
tolerate the peer-shutdown notifications that qcom_sysmon and
qcom_glink_ssr send between independently started/stopped remote
processors.

Add an opaque cluster identifier to struct rproc so that those
notification paths, which live in different subsystems (remoteproc
and rpmsg), can recognize siblings in the same cluster and suppress
notifications between them, without introducing a module dependency
between the two subsystems.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 include/linux/remoteproc.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
index 165ba8fc1d88..5fbb9f69afa6 100644
--- a/include/linux/remoteproc.h
+++ b/include/linux/remoteproc.h
@@ -263,6 +263,8 @@ enum rproc_features {
  * @cdev: character device of the rproc
  * @cdev_put_on_release: flag to indicate if remoteproc should be shutdown on @char_dev release
  * @features: indicate remoteproc features
+ * @cluster: opaque identifier shared by remoteprocs whose SSR notifications
+ *	     should be coalesced (set by the owning rproc driver), or NULL
  */
 struct rproc {
 	struct list_head node;
@@ -309,6 +311,7 @@ struct rproc {
 	struct cdev cdev;
 	bool cdev_put_on_release;
 	DECLARE_BITMAP(features, RPROC_MAX_FEATURES);
+	void *cluster;
 };
 
 /**
-- 
2.43.0

