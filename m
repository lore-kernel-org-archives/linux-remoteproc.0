Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042011;
	b=311ahxQnah6q08HAza/th9ZGlXO3z5pbbYw8p67acc6ydKfGMsYJ4ZphkdXgp7JnV3Bl
	 sJldjhlojLC14vGHxqcyCbbAEJ3bK9VZofynzfBqTEl9I7Y9/OzNM/X+MLMqp1kdW6Tb6
	 P7qzH9LPQRX7r4Tu36IiFFAlx6f9qa4Z6fRzU1jDvkOEWLm/mQ9aXxpoBwH25dN6cJrov
	 0FdrbuSNFtmc81E1BBXu3xYKxDCC/cu9IWe1+yvnj2UOrHRr6eXs1W+ypapCbIP/x1jtN
	 d8e1BfGSwnxdwJp0lEHDHH+OmNP4Z61PSJHfmrVDuUaK0gBLo+csiOHJSCQ/NpCEiyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B4rncFdXod4oMglEgP6e1DCGrTiSd0GSdKepfMN0JJw=;
	b=MacBEqJfetdp4jOTstE7I6PykJ93kpVhRyhqXygf5djYU0tcxzoF1T+WPS7ywlSNXbOY
	 8cerlX8SO0CdSZnLdqNw6+KmGTTQn/fGB1oNrAJ95EB5w35jvi69FJMhHEYzI5PznrrOW
	 YE+eSrwh7h4q51CeOsA5uWJcS67fwTFTQZYHSn7xkNIbbZpphoHm8YB/m8ZXmGLgQjxV4
	 hjP09jMddWEtUNu5leDSAO1QyjW6QC8BXUuVYkAua9ke7NC9zLJ2sgxQ3xSZLQyUN4nju
	 bBW44dZ2qKTnc7iNTa9gpK4UDGd39w4GGJ1QQ9OH9lnRuWaKd2uwpAi7D0gLgW+RQfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XQWTFY0K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b7CEw1mG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B53D606A31C
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B53D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XQWTFY0K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b7CEw1mG
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUB4Y9U3431528
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:33:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B4rncFdXod4oMglEgP6e1DCGrTiSd0GSdKepfMN0JJw=; b=XQWTFY0Kd/Gq1fjG
	ySCPYSQpo0FCVU76ThhW4MlBZJDdiWcRalMwoebKEFV3sZPRoTDH1QBx8nVIPnnm
	n9I6qoJIiLNWGEaO0lxH9ykFPNviYg8Hg4oN+tJBQagnBld8yS2BJcTmxkZJogjY
	wmZqN/Kwq3nzkXgG35Hr9wyufM96oi6gWy179KkyymOQQDC4RubWqTEwVkGdnEsO
	DHgiYKD5ZzVweCiMMDNlb8O5dYEQX+TkynF2TAjPq7AGxJL5DNYpwljtsmriGEp6
	DfwU8Squ8Y8lFHor/L/VGHKe6yrZR1maXIf4fwyteLMry5lBLOQsuH0PayvuVmDw
	QB3zew==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xygam6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:33:30 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so2969794a91.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 04:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042010; x=1796646810; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4rncFdXod4oMglEgP6e1DCGrTiSd0GSdKepfMN0JJw=;
        b=b7CEw1mGY+nDerCmORf5pBwomQvRXzVd9xP/FVfzfdh06pJosK3dQqnupXdyKsUTc/
         TBW0IL8YOMmuaV1TYjgK5+/3u4jgSv48NPLYy3ReDdyZ2pF4pxetoko1+3via0DvMGxL
         BLiZ9ukvsXqdYj8vK6TL9rUlaPGkrhZMRw5/HXXf8SFLD8VkpFDgTcLnxTMGDEPXeO6+
         doiM45TBYfM6HDrZzxG5LRlt2n8vgXcHq+nsHPzMidxv2XRnT5RkvPgD6K7W+K1wuTeh
         gHXN83S3VO4nvVNxsmwnX+wZmLsmsG9jaxlU8FRjjUGYP2IetbjPhFfyrcx4zl6w00xw
         x9+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042010; x=1796646810;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4rncFdXod4oMglEgP6e1DCGrTiSd0GSdKepfMN0JJw=;
        b=w5FF8FDK8bUxJntnmowTchVWibCLR5am3WKqeJ5NDKCip55hM62g3kVfynHV93cpJF
         qMP7rs1R1qP3FXJ9Kb7CrYN2Q638HPuolS7zd2xvWhfshrDsPSZkEgAYSW93AjSNOIzu
         MxhwRX1plPYtkA0L2MgKMZk9OhccoihiC0uU1D5gBTK6tv+8P/388qeuyR5yvSfd6WlF
         Bj6TT9G7ATH2/2TH7T36IE4yUJfnQCMwDg82RpcEKtovpVzRn1fsBr2QI+4W4pS9/Rvd
         paD14z0NYhR6JQfHH+8+crh/8rzdC3SKKBsDanSdQn0u+8BAvp7u5S1NpMi6ItSwuPkS
         7qlQ==
X-Forwarded-Encrypted: i=1; AL+hErEONN/uwinRp8kDRWran7MRBwKBfuYh2TV8qosH0+BhjXizaChMEYavXxg7fcCGQgh801w/eGGZuw0SdqicIIOn@vger.kernel.org
X-Gm-Message-State: APuU4Z8d9dF4jde32YNBH+WkGNRni34COhDwFiHjeq0/xyX5vQgf2wwe
	azxV6Rihb0bA1KHHX1O+hZBz7oK95ceMWcOxsx0s2mYbJMbJA4tdg8lTyn+saXHoLrEiDX7EpPV
	6+QymElYjtftXVub2hOQ6NFQj8E4uI4MV2LvsE5o72q82GhJGvaWr4mZ3jykX2SxbUQ5i8E/N
X-Gm-Gg: AZFdTZduF0dqeCKqLChXlFzjXZsIqSmiahaADCvTBo2Dm+egE3rN0V6aBNC68j9iSQX
	Ojd07jtDENgPgf6eO8VhHCzeIF/1jYFauISG548iRh0MsOZfGkEiq1gf61qGz9hfjkncphV23nD
	3K0Nh97jkrow0ZViwVnuOYUGtAPigjc4jaySGsDNhKh+2qiMoQN8D3nEEWmq+8cIB03ZUThuGVy
	QWYwZ1y2YENdxJFiL2dL0GlvnIGD1o9BAVg3nyJrRk8Y4dMgdsXz25a0lFzRiziNMV2ed/SEaGi
	CRWz3C1aKuMfbiFAbck+XmcOJ+T9z6UJFab69+vJfT2SOSzko7GCUrDukzEdH2/uKZ0P90+jOUg
	pzh4ZcXCDrZ7KYcmFjt+TZYvxfasdDZUZSDbycdEa6+GBhfwx4yN4cl15tI/MriQW++j2ImaXb9
	jcv2blQ5VQGBNjlCp45PzjqDJF7XY7y6xvXD2ApGf0oMbgtHjTWiG2ZXeh9Aixebpu1LIjab0sl
	7k=
X-Received: by 2002:a17:90b:2f8c:b0:3ac:9c37:9426 with SMTP id 98e67ed59e1d1-3b41c92a2c1mr34118727a91.31.1796042009364;
        Mon, 30 Nov 2026 04:33:29 -0800 (PST)
X-Received: by 2002:a17:90b:2f8c:b0:3ac:9c37:9426 with SMTP id 98e67ed59e1d1-3b41c92a2c1mr34118667a91.31.1796042008760;
        Mon, 30 Nov 2026 04:33:28 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0332bfsm18124816a12.22.2026.11.30.04.33.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:33:28 -0800 (PST)
Message-ID: <555377da-c4c9-4b09-b00b-3a5f5a0f05cf@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:03:23 +0530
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
Subject: Re: [PATCH] remoteproc: qcom: ssr: Check kstrdup_const() result in
 qcom_ssr_get_subsys()
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, dmitry.baryshkov@oss.qualcomm.com
Cc: elder@kernel.org, sidgup@codeaurora.org, rishabhb@codeaurora.org,
        sibi.sankar@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261130095354.671481-1-gopikrishna.garmidi@oss.qualcomm.com>
 <559f6ec7-ec8c-4856-97a6-d52922321a86@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <559f6ec7-ec8c-4856-97a6-d52922321a86@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX7ivEO8ymrti2
 f60ZAk8AwsjL3OReLFteZrh4GQu571VADAu7MvGxA4g6shhOQx2V4E+8Ql2fYSU0vdvaKvTkoQQ
 kZ8SfB/ri29KMknwpoLXgmCnJMqPQxoSRJb30Mipgfc1waTXIfPDBFxXw883mMo546Ftjs3z+Af
 Hsz3gjo5lbfhAVtavZCE7YI7OtsoYdwg28AxI1OZZSTXLrWjQi7mO4LZXW8p8ALzs1Z2uxulitU
 0bQQZPVcC9EgQuBnTdHLmY4d1WpemqHDTx5CtvvBAXEWoWbvVQ+1/zxMPgaK4HaxkMITsIFbe5G
 Gq8/2anW7JhxI10R4XoqrkFojn9TQAm06IRYrrZbaOsPkFuqWtapFCawpMKkPo/QM7CNKfzDE1g
 ucJCO1vciuBIUaWEMoDqwAVi/7g2l629q5QWHjfnOpdstT/rlwNoDYGDyvbIQt+Yu5QVz88oIjN
 dD442tlCMR1WEEHsN+w==
X-Proofpoint-ORIG-GUID: aAZRMT9X_vusMDDbkb9aiAzTeGKvQ97A
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d6d1a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=0fT1mq8gW_5nikOu23cA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfXzHaOq5m2ENQD
 VuPaIhFv/HQfRFR5mCl7Ln3CdUqvFNgd/eU3U9FEjiQpA3ow8p32GYhGYhsOVrPszWrZbu6fRWs
 ay8Z1d2/YhjYTHyAM4iPwme6/1eeGSA=
X-Proofpoint-GUID: aAZRMT9X_vusMDDbkb9aiAzTeGKvQ97A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300049



On 11/30/2026 3:32 PM, Konrad Dybcio wrote:
> On 11/30/26 10:53 AM, Gopikrishna Garmidi wrote:
>> qcom_ssr_get_subsys() stores the result of kstrdup_const() in info->name
>> without checking it. On allocation failure the new subsystem is still
>> added to the global list with a NULL name, and the next lookup does
>> strcmp(info->name, name) on it and crashes.
>>
>> Free the entry and return -ENOMEM when the name can't be duplicated.
>>
>> Fixes: 5abfe5cf0b83 ("remoteproc: qcom: Add per subsystem SSR notification")
>> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
>> ---
>>   drivers/remoteproc/qcom_common.c | 5 +++++
>>   1 file changed, 5 insertions(+)
>>
>> diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
>> index 5294e327f158..2bea0c3a61a7 100644
>> --- a/drivers/remoteproc/qcom_common.c
>> +++ b/drivers/remoteproc/qcom_common.c
>> @@ -395,6 +395,11 @@ static struct qcom_ssr_subsystem *qcom_ssr_get_subsys(const char *name)
>>   		goto out;
>>   	}
>>   	info->name = kstrdup_const(name, GFP_KERNEL);
>> +	if (!info->name) {
>> +		kfree(info);
>> +		info = ERR_PTR(-ENOMEM);
>> +		goto out;
>> +	}
>>   	srcu_init_notifier_head(&info->notifier_list);
> 
> If you switch this function to use guard(mutex), we can do direct
> returns here and above
> 
> anyway
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Konrad

Hi Konrad,

Thanks for the review.

I would rather keep this fix minimal since it carries a Fixes tag and
may be backported. I can send the guard(mutex) conversion as a separate
cleanup patch on top if you think it is worth it.

Thanks,
Gopikrishna
