Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660251;
	b=xMAv/WsSxOvAUTLpW3hy45gMcYA7L2NYLxFL0XIXcRhZj215sIUAcNoz1VFQQauXFKuA
	 4wbDq/hQIaKXPCkl6OE2xcbswALrkehIOJKnJecapkKER07JPouqYks1cABa2KgGdfyzQ
	 ++upU10EWBcb5twM9xmYEHMBdq+Y3nWpwkDGsgxcmunudf+O7JZJ/4EviWYkPKAALSTm2
	 yey7itS9HYkGKbntwZH1/VUPWfy/E+oMyRyyMVC0hSdG/m/9SLzIiwo8IJYUWx4EYj5qj
	 nmUAzdBNAQJp2hqUycHNAcS5VT2ts+f+fxGm/BVCGqETyubrc25c4sam2dvFWvnvWcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MosQpms5ZqedkDt5LNxaWPR3yc51sJzZfNPel1TPBd0=;
	b=0qskKyE3hjVmSJ58Q+XbBgJIRINUoZkVQb0Ud9DeQfSZMFZiXv9UdR615kILXLsJJ6uB
	 Fn+rkF1BCgpU3ubzK5F2rEtMiGdBTNu/lEiSybszFpBdn0U5bb+XeZCLBAioTiPfsw/hS
	 v58B/nP7Cd4WdZFktiURd06AjwWg1uzsuf5h38IUJU+N//A5YHUu+zbykIj1T9KJ6tFLN
	 NIIIJjCADeRg/KwMnulaYLMG2sbU9uMm0jxtZtFwKm2ITPWYeM9bsjbI9vqelXrbCSjKw
	 g+uEU6URUhns/Ue4jeBd0gtmsM/Oz9wjCZYuRJ5VOxsOiHBqg71k/MFi3bhpP7855aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJFSHiGm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1OINMYK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B29606A31D
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 16:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJFSHiGm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1OINMYK
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVKUX3507789
	for <linux-remoteproc@vger.kernel.org>; Mon, 7 Dec 2026 16:17:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MosQpms5ZqedkDt5LNxaWP
	R3yc51sJzZfNPel1TPBd0=; b=oJFSHiGm6b04O0nuPeYZVWe4EikklIYEuk3bgi
	Sv3nGT1noEfGyPETq548AbjoDxaM+DMISDkcAIPzRRnKtSukpv6qxPqbfMbbof8d
	Yewk4p9vs2dfcGY+GBTnGLRGb2HezrxGe1QpVt8EVTdJG3lJ7BjUeNn3j59ng/nE
	p7NjgyLMQ0UxDVMtMcRYVKmS4k16KGI0TmFpWuItoJgIJh61MThhBlulIohblG/f
	nt/v91YZ9oUs1m/M48Pwo5AhgPFElWDdChib3O9bv/vnPLu4ueMA091HMFqQnK6n
	BcU1K3FWD87KYHUlA0DOCwgtOyvpgu8laSG1VyXiKxjjug6Q==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf417x3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 16:17:29 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b5f6a28d54so53318637b3.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 08:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796660249; x=1797265049; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MosQpms5ZqedkDt5LNxaWPR3yc51sJzZfNPel1TPBd0=;
        b=Y1OINMYK1/ro1F2mX0ytdvPgbqWWw8bX0BDi+ZKh3+n0OZCTCoVkGqBUg6dsmW6bk3
         wNTG4mRqP9eWC1OesbkkLnMYb2F97q+Yrrj29CmVSyRGXSd07lEe8C9saC3y7UB+R2M6
         mIyC3vZ1pCWWFSuS+nTMxV4wGCLF5L8irh8xsJzRQgmdf94BYayVoVhsIpyG9MaUlm9/
         KiYBBlFvJyNS8DJicHdEiICehMGaaWkqtWoaH1HX8dc83WGzE0xk+7cwd2W1TDCVe/v0
         QNQ8eOwB7aShq6f68AFJNc0L3M2nMPbgy3DQNoVm/usPPLc00J9w5YhQ1PP7BXRf2IOT
         F54w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660249; x=1797265049;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MosQpms5ZqedkDt5LNxaWPR3yc51sJzZfNPel1TPBd0=;
        b=WLpG3hYDUkFYNesgXhdHlFRPbPrzo/U6GBmmNniQsvk14l7QmxXKnO+HfPxQ5ZQOqv
         /09ck3F+a2XEKYrxL8QPzlf5DBEcX1uoxck8kdICHFgQB+0V37bF2GSmA5q4VWk3zJ+w
         H7VqcWRTTelVQHePAZu+CaGQEERYU9AtJZxMFYJZwUB6MwWdVoss31GQct2i9LozxrGb
         2P+60nGrikK7ScWHAiK6VkOzb5nRTznRepWHyi5cDPM38HkaYaFkt63UdekCHzRkhOJg
         sReDqPNtlXYKgBSIFfWyNOntEBNFiCAtU3syiMHiit648JcnVDPVVKEWFPmq9GV12MEE
         EMcw==
X-Forwarded-Encrypted: i=1; AL+hErH5Om/rBhPpXRRRhzlnPTqOikiEpTgcpKtKfV+GdkpZJxX+Pk4UNm/jtgNHyRia+UlooyDhNg6y6/GElOtsJyb8@vger.kernel.org
X-Gm-Message-State: AB4q+uEMaRgh700P1Rnecd3yBmpUSceNbc8Jw1/MW/SUQjKMtW8JDMrm
	ZTb7SkRWUunbuQcsuZxBbMFrhFttH4pke0FiQM3Y7EQ+mXqN0ynq9icLCtpxH/3d1hLf8786Tr4
	iyIjBeRfj5T6radu2HTM/KKoXzYPxqOklhMFOz/GI+O7dqJJ2WSVZ5kXmfs+l+GqCwQt0kYI1
X-Gm-Gg: AZFdTZfpUiGVzBNgKdX1XiMNELg6viWi3hFeEFI3CU8cYWUUiUPXIxlB0jhalPRIALD
	fSnYzntEGg0C3MBlQIx4+QXDFp/sEGnKIWnNK+BRhDBraktpEAgYq0JBEzItwBz6wikj/vMUkR8
	KrYgqVcvlxOttEVkIuMBCADk0BFl/E5qF+M6kRSl9BVLLEtMjkGsF9I4JXPrOxiOHCDaasBEXZV
	jQWZE9Ne2wR0xjG3V3qo5DU4wwONIjPJXBndWUXiisyyfU1Fxy+ti9VcS3IXA21v0YUVdQFgH4Y
	Nvq/XykxYaRnIk0cWaRgwvGR0FCZiMx+TxitbKtIRiHjyQdGkBSe9qQgMqY4Ay/evvLXWVs1Ht8
	r/8MXKqx7/6MrVbknAB19jWXTr7t8+UzSDQ4q72kgHbR2Lvg937KE0+Q=
X-Received: by 2002:a05:690c:9b0b:b0:8b5:341:a109 with SMTP id 00721157ae682-8b660d5dc2fmr42624427b3.52.1796660248582;
        Mon, 07 Dec 2026 08:17:28 -0800 (PST)
X-Received: by 2002:a05:690c:9b0b:b0:8b5:341:a109 with SMTP id 00721157ae682-8b660d5dc2fmr42624327b3.52.1796660247950;
        Mon, 07 Dec 2026 08:17:27 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm319068605e9.8.2026.12.07.08.17.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:17:27 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH RFC 0/2] remoteproc: qcom: pas: Handle the remote
 processors across hibernation
Date: Mon, 07 Dec 2026 18:17:13 +0200
Message-Id: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Oyw7CIBBFf6WZtSQwtihuTfwAt6YLBkbFpKUCN
 SaN/y4+lvfm3McCmVPgDLtmgcSPkEMcq1CrBtzVjhcWwVcNKFEriWtBrUg8xMJTik7cXRzEZLO
 4BuI02lLjomu1w7WXZFhBLZoSn8PzO3KC42EP/c/MM93YlU/9H0t8n+uF8mfJZhZ1YQhl16AhJ
 lQOlfV2g3KjDRJ6bc6u23rnVectaTbQv15vcv/tzdcAAAA=
X-Change-ID: 20261023-b4-remoteproc-qcom-pas-hibernation-546c23d0b9e1
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, Birk Skyum <birk.skyum@pm.me>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3145;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=DQzC2T7ZzjlcrZMRjI4oxPzc2TW+Ttl4v8p8Fmb/TUU=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFtwTpgETyY5/HB6aL4yrhGqELVq4UsP/V643u
 pyS3F3Pv5CJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxbcEwAKCRAbX0TJAJUV
 ViIOD/9xKVbP42eUn11Bzg5r7JpyQXFATmDGRwgPCTuiZk79nWvWOOF8e6GS9SgxFPSl2JaZD0M
 MDZKPnSKG1cEzFXz1XeE8C5ly9lJ+FIdTOutGBXwsR1YjvYCqNjmcah/2u+4Mn+VpdnaKKa1+lg
 chdpVlHjeF3dqKy6fFRpBGsDqV2EaAi8z5HEDBUk2hS0gyKphoNzKwRy9k6mAQmkLqaeUKGssky
 nwSK1aLPVurKAUTbw8Yivn6VuQPY8jQJxKMrWaRDFVKvBYUIDu81jmBY+c5SOgVd/aINp4ReHOd
 atHPOXuunRFvcq/truWdADIT7JTCBnQn49N2WfGoT34QgPxrogc7inIB/skM5+guhimqQyDu33M
 sU4ohxfNedk04gGVhTuYpH3aL8R32N4KFisX587f7QNo0pg5kQv4kqo+1GemkKjYt9EJ8fJJy5F
 3gJXSvdGL3DIAsexbz27T+ZtFOAe6K56TpGdar9SDo9lIFeiyTtBqxwKdWHlvZ1fixrWLJ7UOT7
 RNT3e7KPuHeFdX3Ni338hx80zHUCoodz4q9BzGKTEX4Ams713HrVUqWyeAh0ivDBF0EU8+4r1+6
 unev/pkNbc7tyeD9ywXm47efvZb+ulTgpwswOk9mqIzFMMC9BjSFSOvPs6Yj/d1+lPnjW7pet6o
 O8eVeOYTAbR9CLQ==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: mYXv0o88N5Mlhlv6JqLu2kqCyrBKYZB9
X-Proofpoint-GUID: mYXv0o88N5Mlhlv6JqLu2kqCyrBKYZB9
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16dc19 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vNNW9D6zRpuwPAGVfsEA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX0BsfTyeGnKDS
 nnD7xMhhM6ixTNfmLv1GPS9C4zSV64LTHhXrJg/6k5w95INZLscM4FpkE6kqNU9RDcjkWfawkO0
 fF92xzvChvVtQ5me3660OHwmfhtHIFE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX8eKZyDey3mzu
 GX1V66RGx6EQV5LcDndK63fBacuk5eyDqE4/H08V28EiZFVQW+RMymUjwYfvQ7I2gEEVZzU50j+
 9vcGgs+TOAar/g21FQ34uh8ZBHbS/YDsAW7b7JnlLfe8+P+OHkagDoJmy6sMwkcV9iyvcIAlH76
 24i8ehKajg2HOuKixXyLWnAfjSTRqiWyvTHMaS+s9oVwH0XegLE10O+NUvY9N7b7eVfHFmXv29o
 oOxxD/xoKuLTFklj0XHyrbfibF8Y4cqfG7Tkf69FQRkBAbsTfzBnoObiakWmuv718+jhwmCLBU5
 lbeCSXyemiEZG0cEzHluEoDXMkixRQRZ7tvXIMV9FtoKn9JdRW6bIINb28g0zjQiqzKaMkt1zLZ
 lG1CU5DAPDpL37DfA7XIGvBxnubOImqSL5550xY3PaTsbU/MCKQT0Et7W4+4U1xNa9QUUpgNupm
 SK3xP9wfFB3otL/hZyw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070054

The remote processors do not survive a hibernation: the image is
restored after a power cycle, so the firmware is gone, and the kernel
that loaded the image may have booted some of them again. The restored
remoteproc driver believes they are still running, and everything on
top of them (GLINK, APR/GPR, the audio and the sensor stacks) is left
talking to a firmware that is not there.

Unbind the PAS devices before the image is created, which tears the
consumers down in order through the device links, and bind them again
after the restore, so that the remote processors the kernel starts are
booted from scratch, the ones the bootloader started are attached to
again, and the consumers are probed again. The first patch adds the
detach callback the unbind needs when the remote processor is to be
left running.

This is done from a PM notifier rather than from the PM callbacks of
the devices, as devices cannot be unbound and probed again from those:
probing is blocked for the whole transition.

Two limitations, both about the remote processors the kernel attaches
to and cannot restart, like the SoCCP on Glymur. Such a processor does
not reset its end of the GLINK transport on a detach, so attaching to
it again only works after a power cycle. That means a hibernation
which is given up on after the remote processors were unbound leaves
it unusable until the next boot, and the kernel that loads the image
must not have attached to it before it starts the restore. Nothing
enforces the latter yet. Ideas on how to deal with both are welcome.

One part of the second patch deserves attention: binding the remote
processors again probes their direct consumers again, but not the
devices that depend on those consumers through a link of their own and
were unbound before their supplier, like the SoundWire controller using
the clocks of a LPASS macro. The driver core does not probe those again
when the supplier comes back, so the patch gives every platform device
that lost its driver along the way another chance. That is a workaround
for a gap in the driver core, and I would rather fix it there if someone
can point me at the right place.

This depends on "soc: qcom: smp2p: Start over after a restore from
hibernation" from Birk Skyum:
https://lore.kernel.org/r/179158127177.70185.5691100900886332545@pm.me

Bjorn has applied it as commit df7a6d730249 on the drivers-for-7.5
branch of
git://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git, but it is
not in linux-next yet as of next-20261204, which this series is based
on.

Prepared with help from an LLM-based assistant.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Abel Vesa (2):
      remoteproc: qcom: pas: Add a detach callback
      remoteproc: qcom: pas: Unbind the remote processors across hibernation

 drivers/remoteproc/qcom_q6v5_pas.c | 286 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 284 insertions(+), 2 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261023-b4-remoteproc-qcom-pas-hibernation-546c23d0b9e1

Best regards,
-- 

Abel

