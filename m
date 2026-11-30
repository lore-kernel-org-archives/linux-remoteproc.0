Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017847;
	b=q1lVR0NYUIBnGoMWzfl7MTNDfRvjH6zJNf6Xt0C5heshs9STIjeDKj4V02tmE21i11qK
	 LIIbRyALdBS+4mMFMU4RgJee6yCycGtIqL/4f7nqhPfjRUUW08DENNKrL/ON2PBtX/6Oa
	 53jcjzVyoWavXweVKOZqEwDYw5sfwY6dQYqeJxS8J9ENTeqOe9ADXm1310TN9muhxvbyO
	 9hHE+Yg3USe76L/BBzL/CkKQzWQvQ19fsz8x28mBt9qrEr7d7UsNXZBGsrdVWRvwTlBGR
	 u8YSdrSGabLMVC/ZH515dhwEDhaNcegnrrJfAf+ViFadrQ9Bb/7dMTlEYFhalV/h8dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vSK845D0f8v14uoQtub1kWxiYJa7ZVwicqTmxcOd2c8=;
	b=bW3UO0F8GPPSj9YrFeyg+t7v3+izl7EZxicDZd9LI0rE3k58YKyX/MjJbr2CYrvW0gfF
	 VM5sRKlHWKVREgMzW9jH2e6NiXJiXHeDVBx/LhSoreBHmVB/APLv8JU/EY7rHIh+8NDx5
	 OeHHAbONXFDAlJ7qXx62jkdUUqCVvXVvVckm+HU+KRlTvKCrk/RoOhmHpmxQdAmemXWNl
	 L1Wlcr9wbR5T3SxqI4cduvBYIJ5gmb4t3UuoFBmsS/26C62XTnyd90d75xDbjYxIuVMVZ
	 YffNiulPue0jczHk2EV1dwxdT8Y43Mv80jcxLl+p61lSJeAD1+PGHUeSGPwmg3SJUXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Jh/AKdrI";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MIFkZ859;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EFC606A31C
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 05:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EFC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jh/AKdrI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MIFkZ859
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GUsD008251
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 05:50:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vSK845D0f8v14uoQtub1kWxiYJa7ZVwicqTmxcOd2c8=; b=Jh/AKdrI+bjlZZ+V
	WV6wD2lP3xinhQRTH8EWHQGIOPSMBfZ67VA0PF/pzZsiRQ1KFjDjTTWWZ/mLyc7C
	wxYnr+5YqNIBCV5DrghSqdWI+Vw0GiuxGNKhGJHRyWB7vmDaNiyxQBbofYEtY6zF
	ZgnAT3s4MNCWcyqLTiQWL3KoiFcpBrytWuobTDr3Ab8l7LqBZd4JBJg+hUhk2Njm
	7InZfkxfqQ9qHbT3Usy+vwOm2YmUcVwHVcm8lXJ9t9QJ6McePQcuDNpY0bX2y+ix
	SbIJr2fVoY4n0cqQoXaYdu46DlvpsY7LPbCJQElm8swaMbzebH0B/xJ2B7iG6GEU
	8C7g8g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jcprm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 05:50:46 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b08aee6b3eso8557730a91.3
        for <linux-remoteproc@vger.kernel.org>; Sun, 29 Nov 2026 21:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796017845; x=1796622645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vSK845D0f8v14uoQtub1kWxiYJa7ZVwicqTmxcOd2c8=;
        b=MIFkZ859FNiTNoth5PIW/v5O+V+X+Vl2AtYyg+BMK2WqOtix61Kx919o3jiwRa15GH
         m4rQ4okxb0UySolUsQzVISpIr9ISu/4QwiZ4OzFFYbn7wXQx123w/vw8vzE3P7mbgGXi
         kJV0+ZZzt5jvjblilYeal12KGDLAmbh4DT7dyvnpQky4E8Puw0rfxUQ2+rfv5UX8xPOJ
         qYFRBpIR9ewRDCfY4H6ezNJDns6Rc6OKAM14T7z/qjeaAQABo35KN80MF0eOmt1tkEtL
         SJylmhmBWBv+QiVxXh4L5xhMIe/23ocOlsdjXxBDjXaKIKbMh4umqi451dyGZ0QzYV+0
         Smsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017845; x=1796622645;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vSK845D0f8v14uoQtub1kWxiYJa7ZVwicqTmxcOd2c8=;
        b=A1Hd3yuDEj0gbORmf5BB0vCmngBS/BaT+W9m6NFabSJ66lZRVJ1Vhe0f2bfsHM8l8S
         MLKn1v11WmtemoHBflO0Yo1mQ4NS5fpwrLrNZNFSO3PZ2pYfydr5eydJz/9KIN1zJ3Ey
         CMFkPYEgL+aPtuM2VGHmrs9NuJHX+DT3DDyIKkM0Jm+d4xqgckJdRQvX8vXx7F69MZij
         pDid1tgx4/5Rg1U2q3n2Np4vzdgQz4jMFWQozoulkIGPFHV7kpWVX8ZqxyY3iWUe0wIV
         PFOgZy8XhWTZLnvy+rc/ceHa3XnqkyHuzHq4/egSb8kUs/YRzpvTgSZfLJUIEibOGKN5
         CPpA==
X-Forwarded-Encrypted: i=1; AL+hErGBcpSLASfpeC8Dsr2yLG6d0KDXJHlxpl/czvc2CQIx/t9qmx3DgLYs1TujFqELWLo7UgAhXF8bbY8siCF00ZyK@vger.kernel.org
X-Gm-Message-State: APuU4Z+cztp9a9MoO8RHVONhKrJdLkJFZqBRWV2KsScGXySlSQENgPze
	rDgSQgVljMb9LjUZ95K1sVkboO/OxH16ACyCz9YlB0D5inolS4ZRutyOONbOcH7URS7573E3JN3
	bi4ZwHrI1L3C+9I9ToEuTZOvH3bBPe1/3mQ8oRdyRPDC0hF5x+bBCXjXjitWYDqYySwSSgBAd
X-Gm-Gg: AZFdTZdynQ3CCI4k5HguWwKhVgQF4ZTjOgHHsDUwa8IPwzUJkU7yb5nPsGPIKyucEZn
	j/VzZmBE4HV/pL14wftunpuGg+RaKF4iBWtpITB21f6FnrwGdGCtutw6+eWWbssXFR+P1AuCfjC
	S/O5FtYninPpWI1LdlZDUy3rMCTAM37fv/3rwOIDCat/VZe+UBBrQPiq1vkIxsFjg3Ng5DiV1dh
	+i9Ont4GZ3DrJWZakr0ALoJFyIfTy58w2LcjpGEREFtNzIfUIIz19oG4SWAlreb/8XUjk5J88/H
	CToXnfWoKkUPhkIj+pF5daNQ0ItvVgSYX897NTkkw/2e0dX3paQzWt4qxTcTyA493nn2gIvEIkC
	eMP8xYT4MZuPIpjqT6bRCgMgV80vYiFS6/U670tyShy8w1qFCeeUVypoLfCN9G8JZEalP7Cx1Qy
	uiE8maLCVHISW0KUxruXN1MiVdvIrqfQ3eAuGFiEc9ADLpgul66cNFN7Sf/F0S80gMK50xeICJI
	ZY=
X-Received: by 2002:a17:90b:4a48:b0:3b4:1884:984c with SMTP id 98e67ed59e1d1-3b41c7b573amr31816825a91.6.1796017845347;
        Sun, 29 Nov 2026 21:50:45 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3b4:1884:984c with SMTP id 98e67ed59e1d1-3b41c7b573amr31816806a91.6.1796017844861;
        Sun, 29 Nov 2026 21:50:44 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b21e19fsm19895125a91.0.2026.11.29.21.50.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 21:50:44 -0800 (PST)
Message-ID: <cc59003f-6a43-48ba-b784-6ca3c39dcdd3@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:20:39 +0530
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
Subject: Re: [PATCH] remoteproc: qcom_q6v5_pas: Don't mask shutdown error with
 SMEM lock bust
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, abelvesa@kernel.org
Cc: quic_clew@quicinc.com, quic_rmaina@quicinc.com, konradybcio@kernel.org,
        sibi.sankar@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261127092656.2064915-1-gopikrishna.garmidi@oss.qualcomm.com>
 <4ef53fcc-77f0-43f2-a01f-2fb097d1fbe1@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <4ef53fcc-77f0-43f2-a01f-2fb097d1fbe1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Fi-t5lKTNZtUlN4lEyJA2H71Nmkp1-9n
X-Proofpoint-GUID: Fi-t5lKTNZtUlN4lEyJA2H71Nmkp1-9n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyMyBTYWx0ZWRfX8oF3FtH1gBMZ
 wU9ocyfDfQGzyW9rhkDHZlu05ZBVuyrdKiOnOQVKSefm6p1CQlK9K6J3fmWlzkJh7En8H/k2kTh
 HfWpQrTZBvWE0/nEnUFHojbEnnQMfvLo/UxFSmiY/AXJomZ7J9gmg8N6iAqwiKUjXW2NQIvcN2N
 MwfGTvEHCQ0N8UuOO9jlqCAAOxEwIKyA91fbpXMOtHfKQf74VUefqkRpXbM+ceHDPwP4F6ZOR+X
 i66wLNqh0vCpUZp9gIucxbinCac6+4Q+I/XYNoZvyNwXd1XGOxXC4SKCdERA+p/MAB4CsPIvpbK
 0+/9PirbXxLjDrB74ceTINuFLOvhxNfxo/+FDOfaqghSJ95RalJdGSdaBsvMhW7T2bba94Wfsdv
 4xYFMAOsS9O/6KwiIYbYbSveWHSe5DVrRspaP4Yqx6QZiGWuDeBSA/zigMh/Wfrs2oDn748FjZ5
 nBK4+xNRR2PV5uLycGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyMyBTYWx0ZWRfXwXbr/C1PK3S8
 r4BS7L4vnsKgJpyBY7Y+Ln4LxdrcYeycursxlG/3IfPI8ol2LZaSM+nFNXy0dbmr7FUBxspK1Bd
 JQ9F+n7dDz3W/4wdRn8C++FCyN89G08=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0d0eb6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=_XPyvEA6kmtmL__hQ4EA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300023



On 11/27/2026 2:58 PM, Konrad Dybcio wrote:
> On 11/27/26 10:26 AM, Gopikrishna Garmidi wrote:
>> In qcom_pas_stop(), the return value of
>> qcom_smem_bust_hwspin_lock_by_host() is assigned to ret, which discards
>> the result of qcom_pas_shutdown() (and of the DTB shutdown) collected
>> above. A failed shutdown is then reported as success whenever the lock
>> bust works, and the caller carries on as if the remote processor were
>> safely stopped.
>>
>> Commit 9db31edf92dd ("remoteproc: qcom_q6v5_pas: Fix error masking in
>> qcom_pas_stop()") fixed the same problem for the DTB shutdown but missed
>> this one. Keep the first error and only report the lock bust result if
>> nothing failed before it.
>>
>> Fixes: 568b13b65078 ("remoteproc: qcom_q6v5_pas: Add hwspinlock bust on stop")
>> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
>> Assisted-by: LLM
> 
> This tag is obsolete, please drop it (checkpatch should warn you if
> you're on linux-next/master)
> 
> Konrad

Ack, I'll drop the obsolete tag and send v2.

Thanks,
Gopikrishna
