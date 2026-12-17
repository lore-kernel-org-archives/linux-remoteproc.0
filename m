Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503586;
	b=rqhepN3NvlGQknH4HTYHi9+eIKFjA1zq258tVwD9rvBa/KEdAi8+1GsYCrI+A0/EtDvw
	 rZoq7ent4edc9QKwR687Kf2I5gQ+b4FakSd3lNNNtO7MGM1goL1nLwwdzKswJsgwVbxyz
	 CCErd48Aho2ddjw2kenzA6/xEMMreuC9Zv1hUOlhJWiB6tHEyPS3Xg4z0RcW9VgPXsDT+
	 mI7gprLmqxRIse9GqZdx+r2yvekHQyJKMkqB9L1TyRwsNO+vVsdsAPon9lc+JwWT7Vqfl
	 bZDE0VvPp6hGzs35UdTcTWuK4eElhYPCyPbb1+xTWGcJU1i4suCY62LeLEalFyHRCQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=;
	b=uPuFiL7pnmor3fF4XopU46H8WVbCUMyEUak1rWao11Lfhp7aYGtANJOQsrK7mRtOfL5t
	 OGw6NT8Ug7HM+O9wMfp4DUm0JurcbAJ3bwjWCJ/Zjp+NF71vqyvZBiHAcZeXc5SqAGDRj
	 hFY2O96Tq01bERtNUIF1qqihiiIfsJAl30QEOp3sNkAeX7jWdUJf9njGKZTRiUG8WXGAG
	 qJOO1iqgltAsTh6Zor/Vuf2Ehomk1jZHSAiyVkIEiQN7xq5Ps0zxhVjqi6j7NTpm00i2k
	 gLT8TmvoDI3/KmRtB7A1ykBeclMxj7FgbyHxmJvXVeFtUUxjzPBD+4uzjijNXRzec1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UTNL5h7s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4sXpNLw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD519606A32E
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 10:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD519606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UTNL5h7s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4sXpNLw
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cTkX508765
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 10:33:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=; b=UTNL5h7sbAKX7C2c
	zHbRz/gBZvH60TKqwH6tQBGM6nigx8ncCWRtNkZoe5qRC6ysruGy6E5kfkG5fGe2
	BFKtmvSvE09mNgGcYywdg9WEUsHb6gTTZHwJZCAuXoz7oAocWGTsaSdWZkT15ZY2
	oSw58U6Bq1Ustt3OPjE0RGQ8f668qNv7We0qM2zFTfa6IX2yZp1nbvwoKCiP26U1
	lo05lR9JtyeEUs7nzQBt2RBf38/fUTF2AZXToo9DpsbBhdvgrN2k1r122xpUh6dB
	ttg/ty/Kw4OXVZhmRIdc+E762nL5JaITiRqinNhx22/T/nSFRbSovaSxYo2zRpS9
	9ehWrg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn35s8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 10:33:04 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e8dbc494bso15843585a.2
        for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 02:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503584; x=1798108384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=;
        b=h4sXpNLwTrq6gmOW3QWILGIBfhq5tYDr7P1ioafMxEuRRs2lQsVL1J9LPYPy5IXRbT
         8rnaAytjbUtgLsCi8ANuBY/6LhRXnLNnchl0dBZi3Ao16HckmJUAOvE5zrAud6KZOzC5
         BpQm5G4iueNckhnMQgsPMbivPluyOrX9eOFFPJeoGdS4g0jmjN3uO6t49xD8ZDuSAphi
         UdoZ3eob/PiklRxxGeVl9xnJhbKtBP+44c2EVYYgC8/YWBm1H4XuhCysejH02o6aoXdJ
         kWglQ0HpdovkXi47oDVgGCxFIyY48zpNuAn75mwOqBX73koa1BEGrL2z8KddOOYKbbND
         MzHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503584; x=1798108384;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=;
        b=WFjVGgy0YvIS1EiHVXQONhB74DfbwVIowaqNtQuZKsbdWCHrkfjsczb3TUMeEoFZOF
         hqeJgIfk8mWHBgnWgCrFpdl5cmHT18J03jgI0yCg/1RcL5U9cJcb2Q/xTNKG1JHfiRGS
         SjjWAMAx1a3HazHzDCwx8hhjH064hpN4XIJeRXN40AfFdgOCM3gH+KfCX2ZwR/qGrbsu
         +Jno6S5i5LHK6f5cYD1kYhJKiUTE5qV7jbfBP/Xe41PTPSOJgtNAXTbWRdlwfIWL0+/o
         YaVowdQ5+dVR+LBa5pNC44+LeucAvsTIAwl7+EbD/+QFmbYR5tOqdILclWLdJR/86zfy
         lCRQ==
X-Forwarded-Encrypted: i=1; AL+hErG3EyGh1xBWwHsdXnwznEZyqEjvgl4oVIuiNtBo97+8DQ7R12iMkCBJ3/JrqFCyPCdud6gp5QFMd9nicndOKODL@vger.kernel.org
X-Gm-Message-State: AB4q+uEkhAIVkebt/k4Qs9s8wFIM+cyTQxv7VA4752s+BSsEgNLjF8q7
	sxe3FZQyyLXjI6Pi38FWHeT6ZmPH7N24wmq4yZ8z6Drd+HDuxxFqWBRuRJTvRdJRY6eyi/Ug+Ja
	++9U19bG/QFv3hCNGwuy8A/QDZXOVGpQmHyCpBmVmTTDhE7QZh03+uYUVTZCPrM9AKTd5z2Ik
X-Gm-Gg: AZFdTZeHPHQ8c0oNEoLy3NOvSaj9IzWM/+wsW9F5k6rklEICF96z98/BQPdqkAAt7Pe
	9RU9tax0XQUbqJlOpbFg1SiIAAorPPWfdc5UhYIjA2BX9CTvJSq1MZu8hAi86QYHC538pBLLmCs
	PwryKllwtHSzfWgqAICzV6tWCq+lSr3yUK6XfQuTxF/uwjYqPBCPacpcmEwaC0XK5cWZIj9Pirl
	763GoVDPIHEiF1GrFeeQAkR7z8So0UTURawBU/EC0+dotkj+dN4AlRvc/4HZ7QrzIeOxj33mw0x
	lUjh9XZr5K+Od2PRHl+2l1IHkS0j4dqWVMtMpjbqfZohChMxh/4Mc76jYBSvgjtUnWDUy0fiGRu
	D7gFStI0wpM136tfwjUHBs2Qjv+65gjHWsLaCtRwbtLDuiG3ZtV2FNcsR/O2jSgYCwkZn3fOAbT
	8ewvrL+Q==
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr200712585a.6.1797503583743;
        Thu, 17 Dec 2026 02:33:03 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr200709685a.6.1797503583276;
        Thu, 17 Dec 2026 02:33:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm2807363a12.29.2026.12.17.02.32.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:33:01 -0800 (PST)
Message-ID: <0d1d65b1-c9dc-4882-9e69-fa799645c4e7@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:32:55 +0100
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/9] Migrate PAS clients to qcom_mdt_pas_load() and
 qcom_pas_prepare_and_auth_reset()
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 3ZUXuXM8qlDHY5Rl7nUe-YwBKU2RVxEE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX5n64di90hApV
 0ysIrGaI1lABK6x8QKU0QuathzUkohgcthevJGZ3J3fwEHQX58kNlKc2QHv5EU8SnTIiuQvll8/
 D48/jxO1RgZowTXtEM3ESJGi//WemRnzgjxP3CTooJ93xW6ailRPm9Tt/MMhwpn9macUswKpmRn
 U7bXuT0jy0g85e9QIMtQYuR3r6LcTqyyKpRQAhnt4t8yaCnL0NxJ3sg9xUowe+J/0parkZjqVjr
 oeg6zG1BVp+qXKgzCpU+pGD+QtQ2RF/C3tONvw/hN/l87j8CBSY5etdD44A5rSCT4MCQA4DirJK
 OJwfu3J+uDKrZb1UNhfbmd//RbBnkZ5ly/IZqoRFWWaH21IYadbLKfJA8LsKG0Kkj8ZdGsajn5M
 4RRhnuhTwULodpH4Xo8YWRaHqtiiHdMhkM4gheF0GQnA1uFVNHIGqsjrqk4rIy4cKtJjv4OQ5iZ
 cISrU11UWIcLRoEw7tg==
X-Proofpoint-GUID: 3ZUXuXM8qlDHY5Rl7nUe-YwBKU2RVxEE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfXyl//XmOx6dpJ
 DF8fdrt554WpUgHZEX28YB9xabdavEwvCdyz7F6y8eMtZdHgBuiWOndmcrkt+WspCO31ALk04RU
 KcQBwlKgL9CjUvPSTSVSL4kidAq0mms=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23ba60 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=oDnw5ChOTzSnzWG-7g0A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170041

On 12/9/26 8:24 PM, Mukesh Ojha wrote:
> In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
> public function, migrate every user to the new PAS context-aware API
> qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().
> 
> This series migrates every remaining caller of the deprecated APIs
> (qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
> removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.
> 
> Requesting the Ack from subsystem owners to get this series merge
> through Bjorn's tree.
> 
> Changes in v4:
>  - Addressed Sasiko comments and added new R-b tags.

Sashiko has a number more comments

Konrad
